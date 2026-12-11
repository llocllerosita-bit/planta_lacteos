<?php

namespace App\Services;

use App\Models\Producto;
use App\Models\Produccion;
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\ValidationException;

class ProduccionService
{
    public function __construct(private InventarioService $inventario) {}

    /**
     * $usarToda = true: el lote consume TODA la leche disponible, así el stock de leche queda en 0
     * y la planta está lista para la siguiente recepción (no quedan sobrantes "fantasma" por redondeo
     * del rendimiento L/kg). Si es false, la leche se calcula con el rendimiento del producto.
     */
    public function registrar(int $productoId, float $cantidad, string $fecha, ?string $obs, int $userId, bool $usarToda = false): Produccion
    {
        return DB::transaction(function () use ($productoId, $cantidad, $fecha, $obs, $userId, $usarToda) {
            $producto = Producto::lockForUpdate()->findOrFail($productoId);
            $litros   = $this->litrosAUsar($producto, $cantidad, $usarToda);

            $produccion = Produccion::create([
                'producto_id'        => $producto->id,
                'user_id'            => $userId,
                'lote'               => $this->generarLote($fecha),
                'fecha'              => $fecha,
                'litros_usados'      => $litros,
                'cantidad_producida' => $cantidad,
                'observaciones'      => $obs,
            ]);

            $this->inventario->registrar('leche', 'salida', 'produccion', $litros, $userId, null, $produccion);
            $this->inventario->registrar('producto', 'entrada', 'produccion', $cantidad, $userId, $producto->id, $produccion);
            $producto->increment('stock_actual', $cantidad);

            return $produccion;
        });
    }

    /** Litros que consume el lote. RB-03: nunca más leche de la disponible. */
    private function litrosAUsar(Producto $producto, float $cantidad, bool $usarToda): float
    {
        $disponible = $this->inventario->stockLeche();

        if ($usarToda) {
            if ($disponible <= 0) {
                throw ValidationException::withMessages([
                    'cantidad_producida' => 'No hay leche disponible en planta para este lote.',
                ]);
            }

            return $disponible;   // el stock de leche queda exactamente en 0
        }

        $litros = round($cantidad * $producto->litros_por_unidad, 2);
        if ($litros > $disponible) {
            throw ValidationException::withMessages([
                'cantidad_producida' => "Se necesitan {$litros} L de leche y solo hay {$disponible} L disponibles.",
            ]);
        }

        return $litros;
    }

    private function generarLote(string $fecha): string
    {
        $prefijo = 'L-' . date('Ymd', strtotime($fecha));
        $n = Produccion::where('lote', 'like', $prefijo . '-%')->count() + 1;

        return sprintf('%s-%03d', $prefijo, $n);
    }

    /** RB-08: un lote solo se corrige/elimina si su queso no fue vendido. */
    public function actualizar(Produccion $p, float $cantidad, string $fecha, ?string $obs, int $userId, bool $usarToda = false): Produccion
    {
        return DB::transaction(function () use ($p, $cantidad, $fecha, $obs, $userId, $usarToda) {
            $producto = $this->revertir($p);
            $litros   = $this->litrosAUsar($producto, $cantidad, $usarToda);

            $p->update(['fecha' => $fecha, 'litros_usados' => $litros, 'cantidad_producida' => $cantidad, 'observaciones' => $obs]);
            $this->inventario->registrar('leche', 'salida', 'produccion', $litros, $userId, null, $p);
            $this->inventario->registrar('producto', 'entrada', 'produccion', $cantidad, $userId, $producto->id, $p);
            $producto->increment('stock_actual', $cantidad);

            return $p;
        });
    }

    public function eliminar(Produccion $p): void
    {
        DB::transaction(function () use ($p) {
            $this->revertir($p);
            $p->delete();
        });
    }

    /** Deshace el efecto del lote en el inventario (devuelve la leche y quita el queso). */
    private function revertir(Produccion $p): Producto
    {
        $producto = Producto::lockForUpdate()->findOrFail($p->producto_id);

        if ($producto->stock_actual < $p->cantidad_producida) {
            throw ValidationException::withMessages([
                'cantidad_producida' => 'No se puede modificar: parte del queso de este lote ya fue vendido.',
            ]);
        }

        $producto->decrement('stock_actual', $p->cantidad_producida);
        $this->inventario->quitarPorReferencia($p);

        return $producto;
    }
}
