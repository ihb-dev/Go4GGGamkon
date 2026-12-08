<!-- Header section start -->
<header class="header sticky-header">
    <div class="has-container-fluid">
        <div class="header-full">
            <div class="left">
                <a href="{{ route('home') }}" class="logo">
                    <x-luminous.logo />
                </a>
                @includeWhen(
                    !$user?->is_seller || !Route::is('seller.*') || Route::is('seller.details'),
                    'frontend::include.common.search-form')
            </div>
            <div class="middle">
                @if (!Route::is('seller.*') || Route::is('seller.details'))
                    <div class="navigation-menu">
                        <ul>
                            @foreach ($navigations as $navigation)
                                @if ($navigation->page_id == null)
                                    <li>
                                        <a href="{{ url($navigation->url) }}"
                                            @class([
                                                'active' => url()->current() == url($navigation->url),
                                            ])>{{ $navigation->tname }}</a>
                                    </li>
                                @elseif ($navigation->page->status)
                                    <li>
                                        <a href="{{ url($navigation->page->url) }}"
                                            @class([
                                                'active' => url()->current() == url($navigation->page->url),
                                            ])>{{ $navigation->tname }}</a>
                                    </li>
                                @endif
                            @endforeach
                        </ul>
                    </div>
                @endif
            </div>
            <div class="right">
                <div class="has-enable-disable-search-button">
                    <button class="mobile-search-button">
                        <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 16 16"
                            fill="none">
                            <path
                                d="M14 14L11.1 11.1M12.6667 7.33333C12.6667 10.2789 10.2789 12.6667 7.33333 12.6667C4.38781 12.6667 2 10.2789 2 7.33333C2 4.38781 4.38781 2 7.33333 2C10.2789 2 12.6667 4.38781 12.6667 7.33333Z"
                                stroke="#303030" stroke-width="1.28" stroke-linecap="round" stroke-linejoin="round">
                        </svg>
                    </button>
                </div>
                <div class="auth-language-cta">
                    @includeWhen(auth()->check(), 'frontend::include.common.notification-accxone')
                    @includeWhen(auth()->check(), 'frontend::include.common.chat-accxone')
                    @include('frontend::include.common.lang-switcher', ['langSwitcherClass' => ''])
                    @auth
                        <div class="auth-language-cta-inside">
                            <div class="auth-cta auth-cta-2">
                                <div class="start-selling">
                                    @if ($user->is_seller)
                                        <a href="{{ buyerSellerRoute('listing.create', 'category') }}"
                                            class="primary-button">
                                            <span>{{ __('Add Listing') }}</span></a>
                                    @endif
                                </div>
                            </div>
                        </div>
                    @else
                        <div class="auth-btn">
                            <a href="{{ route('login') }}" class="primary-button">
                                <span>{{ __('Sign In') }}</span>
                            </a>
                        </div>
                    @endauth
                    @auth
                        <div class="user-box">
                            <a href="javascript:void(0)" class="user">
                                <img src="{{ auth()->user()->avatar_path ?? asset('frontend/default/images/user/user-default.png') }}"
                                    alt="AVATER IAMGE"> </a>
                            @includeWhen(auth()->check(), 'frontend::include.common.user-content')
                        </div>
                    @endauth
                    <div class="bar-button">
                        <button class="td-offcanvas-toggle">
                            <span></span>
                            <span></span>
                            <span></span>
                        </button>
                    </div>
                </div>
            </div>
        </div>
    </div>
</header>
<div class="full-page-overlay"></div>
<div class="full-page-overlay2"></div>


<!-- mobile search modal start -->
<div class="mobile-search-popup">
    <div class="container">
        <div class="logo-and-close">
            <a href="{{ route('home') }}" class="logo">
                <img src="{{ asset(setting('site_logo_dark', 'global')) }}" alt="LOGO">
            </a>
            <button aria-label="Close" class="close">
                <svg id="fi_2961937" height="20" viewBox="0 0 64 64" width="20"
                    xmlns="http://www.w3.org/2000/svg">
                    <path
                        d="m4.59 59.41a2 2 0 0 0 2.83 0l24.58-24.58 24.59 24.58a2 2 0 0 0 2.83-2.83l-24.59-24.58 24.58-24.59a2 2 0 0 0 -2.83-2.83l-24.58 24.59-24.59-24.58a2 2 0 0 0 -2.82 2.82l24.58 24.59-24.58 24.59a2 2 0 0 0 0 2.82z">
                    </path>
                </svg>
            </button>
        </div>
    </div>
    <div class="search-box">
        <div class="container">
            @include('frontend::include.common.search-form', [
                'searchFormClass' => 'search search-modal',
                'fromMobileSearchModal' => true,
            ])
        </div>
    </div>
</div>
<!-- mobile search modal end -->
<div class="td-offcanvas">
    <div class="td-offcanvas-wrapper">
        <div class="td-offcanvas-header">
            <a href="index.html" class="td-offcanvas-logo">
                <x-luminous.logo :dark="true" />
            </a>
            <div class="authentication-and-close">
                <div class="auth">
                    @guest
                        <div class="login">
                            <a href="{{ route('login') }}" class="auth-btn">{{ __('Login') }}</a>
                        </div>
                    @endguest
                </div>
                <div class="td-offcanvas-close">
                    <button class="td-offcanvas-close-toggle">
                        <svg width="20" height="20" viewBox="0 0 20 20" fill="white"
                            xmlns="http://www.w3.org/2000/svg">
                            <path
                                d="M1.43419 18.5656C1.49223 18.6237 1.56116 18.6698 1.63704 18.7012C1.71291 18.7327 1.79424 18.7489 1.87637 18.7489C1.95851 18.7489 2.03984 18.7327 2.11571 18.7012C2.19159 18.6698 2.26052 18.6237 2.31856 18.5656L9.99981 10.8843L17.6842 18.5656C17.8015 18.6829 17.9605 18.7487 18.1264 18.7487C18.2922 18.7487 18.4513 18.6829 18.5686 18.5656C18.6858 18.4483 18.7517 18.2892 18.7517 18.1234C18.7517 17.9575 18.6858 17.7985 18.5686 17.6812L10.8842 9.99996L18.5654 2.31558C18.6827 2.19831 18.7486 2.03925 18.7486 1.87339C18.7486 1.70754 18.6827 1.54848 18.5654 1.43121C18.4482 1.31393 18.2891 1.24805 18.1232 1.24805C17.9574 1.24805 17.7983 1.31393 17.6811 1.43121L9.99981 9.11558L2.31544 1.43433C2.19587 1.33194 2.04208 1.27844 1.88478 1.28451C1.72748 1.29059 1.57827 1.3558 1.46696 1.4671C1.35565 1.57841 1.29044 1.72763 1.28437 1.88492C1.27829 2.04222 1.3318 2.19602 1.43419 2.31558L9.11544 9.99996L1.43419 17.6843C1.31778 17.8014 1.25244 17.9598 1.25244 18.125C1.25244 18.2901 1.31778 18.4485 1.43419 18.5656Z"
                                fill="white"></path>
                        </svg>
                    </button>

                </div>
            </div>
        </div>
        <div class="td-offcanvas-navbars">
            <div class="offcanvas-nav">
                <ul>
                    @foreach ($navigations as $navigation)
                        @if ($navigation->page_id == null)
                            <li>
                                <a href="{{ url($navigation->url) }}"
                                    @class([
                                        'active' => url()->current() == url($navigation->url),
                                    ])>{{ $navigation->tname }}</a>
                            </li>
                        @elseif ($navigation->page->status)
                            <li>
                                <a href="{{ url($navigation->page->url) }}"
                                    @class([
                                        'active' => url()->current() == url($navigation->page->url),
                                    ])>{{ $navigation->tname }}</a>
                            </li>
                        @endif
                    @endforeach
                </ul>
            </div>
            <div class="language-switch-mobile">
                <div class="language-button language-button-mobile">
                    <div class="td-form-group">
                        <div class="select-input">
                            <select onchange="window.location.href=this.options[this.selectedIndex].dataset.url"
                                class="defaultselect2 " required="">
                                @foreach (\App\Models\Language::where('status', 1)->get() as $language)
                                    <option value="{{ $language->code }}"
                                        data-url="{{ route('language-update', ['name' => $language->locale]) }}"
                                        @if (app()->getLocale() == $language->locale) selected @endif>
                                        {{ $language->name }}</option>
                                @endforeach
                            </select>
                        </div>
                    </div>
                </div>
            </div>
            <div class="start-selling-mobile-btn">
                @auth

                    @if ($user->is_seller)
                        <a href="{{ buyerSellerRoute('listing.create', 'category') }}"
                            class="primary-button primary-button-white primary-button-offcanvas">
                            <span>{{ __('Add Listing') }}</span></a>
                    @else
                        <a href="{{ buyerSellerRoute('dashboard') }}"
                            class="primary-button primary-button-white primary-button-offcanvas">
                            <span>{{ __('Dashboard') }}</span></a>
                    @endif
                @endauth

            </div>
        </div>
    </div>
</div>
<div class="td-offcanvas-overlay"></div>
@auth
    {{-- logout modal --}}
    <div class="modal fade" id="userLogoutModal" tabindex="-1" aria-labelledby="userLogoutModalLabel"
        style="display: none;" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">
                <div class="modal-body">
                    <div class="logout-modal-contents">
                        <h3 class="heading">{{ __('Are you sure you want to log out?') }}</h3>
                        <div class="btn-wrap justify-content-center mt-25">
                            <a href="{{ route('logout') }}" type="button" class="primary-button">
                                <span>{{ __('Logout') }}</span>
                            </a>
                            <button type="button" class="primary-button border-btn" data-bs-dismiss="modal">
                                <span>{{ __('Cancel') }}</span>
                            </button>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
@endauth
