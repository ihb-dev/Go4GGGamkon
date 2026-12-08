@extends('frontend::layouts.auth')

@section('title')
    {{ __('Login') }}
@endsection
@push('style')
    <link rel="stylesheet" href="{{ themeAsset('css/all.min.css') }}">
@endpush
@section('content')
    <div class="auth-from-box">
        <div class="auth-from-contents">
            <h3>{{ $data['title'] }}</h3>
            <p class="description">{{ __('Enter your email and password to sign in') }}</p>
        </div>
        <form action="{{ route('login') }}" method="POST">
            @csrf
            <div class="row gy-20">
                <div class="col-xl-12">
                    <div class="td-form-group">
                        <label class="input-label" for="email">{{ __('Email Address') }}</label>
                        <div class="input-field">
                            <input type="email" name="email" class="form-control" id="email" required>
                        </div>
                        <p class="feedback-invalid d-none">{{ __('This field is required') }}</p>
                    </div>
                </div>
                <div class="col-xl-12">
                    <div class="td-form-group has-right-icon">
                        <label class="input-label" for="password">{{ __('Password') }}</label>
                        <div class="input-field">
                            <input type="password" name="password" class="form-control password-input" id="password"
                                required>
                            <span class="input-icon eyeicon" data-eye-open="{{ themeAsset('images/icon/eye.svg') }}"
                                data-eye-close="{{ themeAsset('images/icon/eye-open.svg') }}">
                                <img id="eye-icon-img" class="eye-img" src="{{ themeAsset('images/icon/eye.svg') }}"
                                    alt="eye">
                            </span>
                        </div>
                        <p class="feedback-invalid d-none">{{ __('This field is required') }}</p>
                    </div>
                </div>
            </div>
            <div class="auth-login-option mt-10 mb-30">
                <div class="animate-custom">
                    <input class="inp-cbx" id="auth_remind" name="remember" type="checkbox" style="display: none;">
                    <label class="cbx" for="auth_remind">
                        <span>
                            <svg width="12px" height="9px" viewBox="0 0 12 9">
                                <polyline points="1 5 4 8 11 1"></polyline>
                            </svg>
                        </span>
                        <span>{{ __('Remember me') }}</span>
                    </label>
                </div>
                <div class="forget-content">
                    <span><a class="td-underline-btn"
                            href="{{ route('password.request') }}">{{ __('Forget Password') }}</a></span>
                </div>
            </div>
            @if ($googleReCaptcha)
                <div class="g-recaptcha mb-3" id="feedback-recaptcha"
                    data-sitekey="{{ json_decode($googleReCaptcha->data, true)['site_key'] }}">
                </div>
            @endif
            <div class="auth-from-btns">
                <button class="primary-button w-100" type="submit">
                    <span class="btn-text">{{ __('Sign In') }}</span>
                </button>
            </div>
        </form>
        @if (setting('facebook_social_login', 'permission') || setting('google_social_login', 'permission'))
            <div class="auth-social-login d-flex flex-column gap-3 mt-20">
                @if (setting('google_social_login', 'permission'))
                    <a href="{{ route('social.login', 'google') }}"
                        class="primary-button gray-border btn-md w-100 d-flex align-items-center" role="button">
                        <span class="btn-icon">
                            <svg width="23" height="23" viewBox="0 0 23 23" fill="none"
                                xmlns="http://www.w3.org/2000/svg">
                                <path fill-rule="evenodd" clip-rule="evenodd"
                                    d="M22.5395 11.7617C22.5395 10.9462 22.4663 10.1622 22.3304 9.40942H11.4995V13.8578H17.6886C17.422 15.2953 16.6118 16.5133 15.3938 17.3287V20.2142H19.1104C21.285 18.2122 22.5395 15.264 22.5395 11.7617Z"
                                    fill="#4285F4"></path>
                                <path fill-rule="evenodd" clip-rule="evenodd"
                                    d="M11.4995 23.0003C14.6045 23.0003 17.2077 21.9705 19.1104 20.2142L15.3938 17.3287C14.364 18.0187 13.0467 18.4264 11.4995 18.4264C8.50425 18.4264 5.96902 16.4035 5.0647 13.6853H1.22266V16.6648C3.11493 20.4233 7.00402 23.0003 11.4995 23.0003Z"
                                    fill="#34A853"></path>
                                <path fill-rule="evenodd" clip-rule="evenodd"
                                    d="M5.06523 13.6852C4.83523 12.9952 4.70455 12.2582 4.70455 11.5002C4.70455 10.7423 4.83523 10.0052 5.06523 9.31524V6.33569H1.22318C0.444318 7.88819 0 9.64456 0 11.5002C0 13.3559 0.444318 15.1123 1.22318 16.6648L5.06523 13.6852Z"
                                    fill="#FBBC05"></path>
                                <path fill-rule="evenodd" clip-rule="evenodd"
                                    d="M11.4995 4.57386C13.1879 4.57386 14.7038 5.15409 15.8956 6.29364L19.194 2.99523C17.2024 1.13955 14.5992 0 11.4995 0C7.00402 0 3.11493 2.57705 1.22266 6.33545L5.0647 9.315C5.96902 6.59682 8.50425 4.57386 11.4995 4.57386Z"
                                    fill="#EA4335"></path>
                            </svg>
                        </span>
                        <span class="btn-text">{{ __('Continue with Google') }}</span>
                    </a>
                @endif
                @if (setting('facebook_social_login', 'permission'))
                    <a href="{{ route('social.login', 'facebook') }}"
                        class="primary-button gray-border btn-md w-100 d-flex align-items-center" role="button">
                        <span class="btn-icon">
                            <svg width="24" height="24" viewBox="0 0 24 24" fill="none"
                                xmlns="http://www.w3.org/2000/svg">
                                <g clip-path="url(#clip0_2137_450)">
                                    <path
                                        d="M24 12C24 17.9897 19.6116 22.9542 13.875 23.8542V15.4688H16.6711L17.2031 12H13.875V9.74906C13.875 8.79984 14.34 7.875 15.8306 7.875H17.3438V4.92188C17.3438 4.92188 15.9703 4.6875 14.6573 4.6875C11.9166 4.6875 10.125 6.34875 10.125 9.35625V12H7.07812V15.4688H10.125V23.8542C4.38844 22.9542 0 17.9897 0 12C0 5.37281 5.37281 0 12 0C18.6272 0 24 5.37281 24 12Z"
                                        fill="#1877F2"></path>
                                    <path
                                        d="M16.6711 15.4688L17.2031 12H13.875V9.74902C13.875 8.80003 14.3399 7.875 15.8306 7.875H17.3438V4.92188C17.3438 4.92188 15.9705 4.6875 14.6576 4.6875C11.9165 4.6875 10.125 6.34875 10.125 9.35625V12H7.07812V15.4688H10.125V23.8542C10.736 23.95 11.3621 24 12 24C12.6379 24 13.264 23.95 13.875 23.8542V15.4688H16.6711Z"
                                        fill="white"></path>
                                </g>
                                <defs>
                                    <clipPath id="clip0_2137_450">
                                        <rect width="24" height="24" fill="white"></rect>
                                    </clipPath>
                                </defs>
                            </svg>
                        </span>
                        <span class="btn-text">{{ __('Continue with Facebook') }}</span>
                    </a>
                @endif
            </div>
        @endif
        @if (setting('account_creation', 'permission'))
            <div class="have-auth-accounts">
                <p class="description">{{ __('Don\'t have an account?') }} <a class="td-underline-btn btn-sm"
                        href="{{ route('register') }}">{{ __('Signup') }}</a></p>
            </div>
        @endif
    </div>
@endsection
@section('script')
    @if ($googleReCaptcha)
        <script src="https://www.google.com/recaptcha/api.js" async defer></script>
    @endif
@endsection
