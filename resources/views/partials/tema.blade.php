{{-- Ícono y hoja de estilos del sistema. Los colores y estilos están en public/css/estilos.css --}}
<link rel="icon" href="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'%3E%3Ctext y='.9em' font-size='90'%3E%F0%9F%A7%80%3C/text%3E%3C/svg%3E">
<link href="{{ asset('css/estilos.css') }}?v={{ is_file(public_path('css/estilos.css')) ? filemtime(public_path('css/estilos.css')) : 1 }}" rel="stylesheet">
