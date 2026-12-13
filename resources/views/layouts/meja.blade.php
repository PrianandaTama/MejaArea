<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>@yield('title', 'Master Meja & Area')</title>
    <link rel="stylesheet" href="{{ asset('css/style.css') }}">
</head>
<body>

<div class="container">
    <nav style="display: flex; flex-wrap: wrap; gap: 12px; align-items: center; margin-bottom: 20px; padding-bottom: 12px; border-bottom: 1px solid #ddd;">
        <a href="{{ route('beranda') }}" style="text-decoration: none; font-weight: 600;">Beranda</a>
        @if (auth()->check() && in_array(auth()->user()->role, ['admin', 'kasir']))
            <a href="{{ route('menu.index') }}" style="text-decoration: none; font-weight: 600;">Menu</a>
        @endif
        <a href="{{ route('meja.index') }}" style="text-decoration: none; font-weight: 700; text-decoration: underline;">Meja</a>
        <a href="{{ route('pegawai.index') }}" style="text-decoration: none; font-weight: 600;">Pegawai</a>
        <a href="{{ route('supplier.index') }}" style="text-decoration: none; font-weight: 600;">Supplier</a>
    </nav>

    @yield('content')
</div>

</body>
</html>
