<!doctype html>
<html lang="es">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>@yield('titulo', 'Panel') · {{ config('planta.corto') }}</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    @include('partials.tema')
</head>
<body>
@php($u = auth()->user())
@php($act = fn ($p) => request()->routeIs($p) ? 'active' : '')
<aside class="sidebar" id="sidebar">
    <div class="brand d-flex align-items-center gap-2">
        @if(file_exists(public_path('img/logo.png')))<img src="{{ asset('img/logo.png') }}" class="logo-marca" alt="Logo">@else<i class="bi bi-droplet-half" style="color:var(--oro)"></i>@endif
        <div style="line-height:1.15">{{ config('planta.corto') }}<small>{{ config('planta.nombre') }}</small></div>
    </div>
    <nav class="nav flex-column mt-2">
        <a class="nav-link {{ $act('dashboard') }}" href="{{ route('dashboard') }}"><i class="bi bi-speedometer2"></i>Panel de control</a>

        @if($u->tieneRol('admin','recepcion'))
            <div class="seccion">Acopio</div>
            <a class="nav-link {{ $act('proveedores.*') }}" href="{{ route('proveedores.index') }}"><i class="bi bi-people"></i>Proveedores</a>
            <a class="nav-link {{ $act('recepciones.*') }}" href="{{ route('recepciones.index') }}"><i class="bi bi-truck"></i>Recepción de leche</a>
        @endif
        @if($u->tieneRol('admin','produccion'))
            <div class="seccion">Producción</div>
            <a class="nav-link {{ $act('producciones.*') }}" href="{{ route('producciones.index') }}"><i class="bi bi-boxes"></i>Lotes de producción</a>
            <a class="nav-link {{ $act('productos.*') }}" href="{{ route('productos.index') }}"><i class="bi bi-box-seam"></i>Quesos</a>
        @endif
        @if($u->tieneRol('admin','ventas'))
            <div class="seccion">Comercial</div>
            <a class="nav-link {{ $act('clientes.*') }}" href="{{ route('clientes.index') }}"><i class="bi bi-person-badge"></i>Clientes</a>
            <a class="nav-link {{ $act('ventas.*') }}" href="{{ route('ventas.index') }}"><i class="bi bi-receipt"></i>Ventas</a>
        @endif
    </nav>
</aside>

<div class="contenido">
    <header class="topbar d-flex justify-content-between align-items-center no-print">
        <button class="btn btn-light d-lg-none" onclick="document.getElementById('sidebar').classList.toggle('abierto')"><i class="bi bi-list fs-5"></i></button>
        <span class="text-muted small d-none d-lg-block"><i class="bi bi-calendar3"></i> {{ now()->translatedFormat('l d \d\e F \d\e Y') }}</span>
        <div class="d-flex align-items-center gap-3">
            <div class="text-end lh-sm"><div class="fw-semibold">{{ $u->name }}</div><span class="badge bg-primary-subtle text-primary-emphasis">{{ ucfirst($u->role?->nombre) }}</span></div>
            <form method="POST" action="{{ route('logout') }}">@csrf <button class="btn btn-outline-secondary btn-sm"><i class="bi bi-box-arrow-right"></i> Salir</button></form>
        </div>
    </header>
    <main class="p-4">
        @if(session('ok'))<div class="alert alert-success alert-dismissible fade show"><i class="bi bi-check-circle"></i> {{ session('ok') }}<button class="btn-close" data-bs-dismiss="alert"></button></div>@endif
        @if(session('error'))<div class="alert alert-danger alert-dismissible fade show"><i class="bi bi-exclamation-triangle"></i> {{ session('error') }}<button class="btn-close" data-bs-dismiss="alert"></button></div>@endif
        @if($errors->any() && !$errors->has('email') || ($errors->has('email') && request()->routeIs('usuarios.*')))
            <div class="alert alert-danger"><ul class="mb-0">@foreach($errors->all() as $e)<li>{{ $e }}</li>@endforeach</ul></div>
        @endif
        @yield('contenido')
    </main>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
@stack('scripts')
</body>
</html>
