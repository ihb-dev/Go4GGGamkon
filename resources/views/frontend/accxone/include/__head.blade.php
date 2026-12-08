<head>
    <meta charset="utf-8">
    <meta http-equiv="x-ua-compatible" content="ie=edge">
    <title>{{ setting('site_title', 'global') }} - @yield('title') -
        {{ __('Subscription-Based On Demand Online Account Selling Marketplace') }}</title>
    <meta name="description" content="@yield('meta_description')">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="icon" href="{{ asset(setting('site_favicon', 'global')) }}" type="image/*" />
    <!-- CSS here -->
    <link rel="stylesheet" href="{{ themeAsset('css/bootstrap.min.css', $theme ?? null) }}">
    <link rel="stylesheet" href="{{ themeAsset('css/all.min.css', $theme ?? null) }}">
    <link rel="stylesheet" href="{{ themeAsset('css/swiper.min.css', $theme ?? null) }}">
    <link rel="stylesheet" href="{{ themeAsset('css/select2.min.css', $theme ?? null) }}">

    @if (!isset($theme))
        <link rel="stylesheet" href="{{ themeAsset('css/uicons-solid-straight.css', $theme ?? null) }}">
        <link rel="stylesheet" href="{{ themeAsset('css/uicons-regular-rounded.css', $theme ?? null) }}">
        <link rel="stylesheet" href="{{ themeAsset('css/styles.css') }}">
    @else
        <link rel="stylesheet" href="{{ themeAsset('css/nice-select.css', $theme ?? null) }}">
        <link rel="stylesheet" href="{{ themeAsset('css/styles.css', $theme ?? null) }}">
        <link rel="stylesheet" href="{{ asset('global/css/luminous/custom.css', $theme ?? null) }}">
    @endif

    @if (setting('site_animation', 'permission'))
        <link rel="stylesheet" href="{{ themeAsset('css/custom-animation.css', $theme ?? null) }}">
    @endif
    @if (Route::is('seller.*') || Route::is('user.*'))
        <link rel="stylesheet" href="{{ asset('global/css/luminous/custom.css', $theme ?? null) }}">
    @endif
    @stack('style')
    <style>
        @media (max-width: 1199px) {

            /* Hide sidebar by default on mobile */
            .app-sidebar-wrapper {
                margin-inline-start: -300px !important;
                transition: margin-inline-start 0.3s ease;
            }

            .app-sidebar {
                inset-inline-start: -300px !important;
                transition: inset-inline-start 0.3s ease;
            }

            /* Show sidebar only when toggle is active (remove close_icon) */
            .app-sidebar-wrapper.show-sidebar {
                margin-inline-start: 0 !important;
            }

            .app-sidebar.show-sidebar {
                inset-inline-start: 0 !important;
            }

            /* Mobile sidebar overlay */
            .mobile-sidebar-overlay {
                position: fixed;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
                background-color: rgba(0, 0, 0, 0.5);
                z-index: 998;
                opacity: 0;
                visibility: hidden;
                transition: opacity 0.3s ease, visibility 0.3s ease;
            }

            .mobile-sidebar-overlay.active {
                opacity: 1;
                visibility: visible;
            }
        }

        @media (min-width: 1200px) {
            .app-sidebar-wrapper {
                margin-inline-start: 0 !important;
            }

            .app-sidebar {
                inset-inline-start: 0 !important;
            }
        }
    </style>

    <link rel="preload" as="image" href="{{ asset(setting('site_logo', 'global')) }}">
    @stack('css')
    <style>
        body {
            height: auto;
            min-height: 100%;
            overflow-x: hidden;
        }

        :root {
            --td-secondary:
                {{ setting('primary_color', 'global') }} !important;
            @php $rgb =hexToRgb(setting('primary_color', 'global'));
        @endphp
        --td-secondary-rgb: {{ $rgb['r'] }},
        {{ $rgb['g'] }},
        {{ $rgb['b'] }} !important;
        }
    </style>
</head>
