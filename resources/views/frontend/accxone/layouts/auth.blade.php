@php
    $isRtl = isRtl(app()->getLocale());
@endphp

<!DOCTYPE html>
<html class="no-js" lang="{{ app()->getLocale() }}" @if ($isRtl) dir="rtl" @endif>

@include('frontend::include.__head')
@stack('css')

<body>


    <!--Notification-->
    @include('frontend::include.__notify')

    <!-- Authentication section start -->
    <section class="td-authentication-section">
        <div class="auth-main">
            <div class="inner">
                <div class="auth-from-middle {{ Route::is('register') ? 'has-signup' : '' }}">
                    <div class="auth-top text-center">
                        <div class="auth-logo">
                            <a href="{{ route('home') }}"><x-luminous.logo :dark="false" /></a>
                        </div>
                    </div>
                    @yield('content')
                </div>
            </div>
        </div>
        <div class="auth-bg">
            <img src="{{ isset($data['right_image']) ? asset($data['right_image']) : themeAsset('/images/bg-img/auth-bg.png') }}"
                alt="Authentication Background">
        </div>
    </section>
    <!-- Authentication section end -->

    <!-- JS here -->
    @include('frontend::include.__script')

    @if ($googleReCaptcha)
        <script src="https://www.google.com/recaptcha/api.js" async defer></script>
    @endif
</body>

</html>
