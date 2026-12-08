@php
    $ctaData = fluent(json_decode(getLandingData('cta-banner')['data'], true));
@endphp

<section class="td-cta-section cta-overlay p-relative section_space-py {{ isset($bgClass) ? $bgClass : '' }}">
    <div class="container">
        <div class="row">
            <div class="col-xxl-12">
                <div class="cta-wrapper">
                    <div class="row justify-content-center gy-30 align-items-center">
                        <div class="col-xxl-5 col-xl-7 col-lg-6">
                            <div class="cta-contents text-center">
                                <div class="section-header section-header-3 title_mb">
                                    <h2 class="section-title text-white">{!! highlightColor($ctaData['title'], 'deep') !!}</h2>
                                </div>
                                <div class="btn-inner mt-30">
                                    <div class="btn-wrap justify-content-center">
                                        <a class="primary-button" href="{{ $ctaData['button_url'] }}"
                                            target="{{ $ctaData['button_target'] }}">
                                            <span class="btn-text">{{ $ctaData['button_level'] }}</span>
                                        </a>
                                        <a class="primary-button border-light-btn"
                                            href="{{ $ctaData['second_button_url'] }}"
                                            target="{{ $ctaData['second_button_target'] }}">
                                            <span class="btn-text">{{ $ctaData['second_button_level'] }}</span>
                                        </a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <div class="cta-bg-img">
        <img src="{{ asset($ctaData['background_image']) }}" alt="cta bg">
    </div>
</section>



@php
    $footerData = getLandingData('footer');
    $footerContent = fluent(json_decode($footerData['data'], true));
@endphp

@if ($footerContent !== null)
    <footer>
        <div class="footer-section footer-primary">
            <div class="container">
                <div class="footer-main">
                    <div class="row gy-50 justify-content-between">
                        <div class="col-xxl-4 col-xl-4 col-lg-4 col-md-6 col-sm-6">
                            <div class="footer-widget">
                                <div class="footer-contents">
                                    <div class="footer-logo mb-25">
                                        <a href="{{ url('/') }}">
                                            <img src="{{ asset(setting('site_logo', 'global')) }}"
                                                alt="{{ setting('site_title', 'global') }}">
                                        </a>
                                    </div>
                                    <p class="description">{{ $footerContent['about_us'] }}</p>
                                    <div class="footer-social mt-25">
                                        <ul>
                                            @foreach (\App\Models\Social::all() as $social)
                                                <li>
                                                    <a href="{{ url($social->url) }}">
                                                        <i class="{{ $social->class_name }}"
                                                            title="{{ $social->icon_name }}"></i>
                                                    </a>
                                                </li>
                                            @endforeach
                                        </ul>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="col-xxl-2 col-xl-2 col-lg-2 col-md-6 col-sm-6">
                            <div class="footer-widget wow fadeInUp" data-wow-delay="0.5s">
                                <div class="footer-wg-head">
                                    <h5 class="title">{{ $footerContent['footer_widget_1_title'] }}</h5>
                                </div>
                                <div class="footer-links">
                                    <ul>
                                        @foreach ($footer_navigation_1 as $fContent)
                                            <li>
                                                @if ($fContent->page_id == null)
                                                    <a href="{{ url($fContent->url) }}">{{ $fContent->tname }}</a>
                                                @else
                                                    <a
                                                        href="{{ url($fContent->page->url) }}">{{ $fContent->tname }}</a>
                                                @endif
                                            </li>
                                        @endforeach
                                    </ul>
                                </div>
                            </div>
                        </div>
                        <div class="col-xxl-2 col-xl-2 col-lg-2 col-md-6 col-sm-6">
                            <div class="footer-widget wow fadeInUp" data-wow-delay="0.7s">
                                <div class="footer-wg-head">
                                    <h5 class="title">{{ $footerContent['footer_widget_2_title'] }}</h5>
                                </div>
                                <div class="footer-links">
                                    <ul>
                                        @foreach ($footer_navigation_2 as $fContent)
                                            <li>
                                                @if ($fContent->page_id == null)
                                                    <a
                                                        href="{{ url($fContent->url ?? '') }}">{{ $fContent->tname }}</a>
                                                @else
                                                    <a
                                                        href="{{ url($fContent->page->url ?? '') }}">{{ $fContent->tname }}</a>
                                                @endif
                                            </li>
                                        @endforeach
                                    </ul>
                                </div>
                            </div>
                        </div>
                        <div class="col-xxl-3 col-xl-4 col-lg-4 col-md-6 col-sm-6">
                            <div class="footer-widget wow fadeInUp" data-wow-delay="0.9s">
                                <div class="footer-wg-head">
                                    <h5 class="title">{{ $footerContent['footer_widget_3_title'] }}</h5>
                                </div>
                                <div class="footer-links">
                                    <ul>
                                        @foreach ($footer_navigation_3 as $fContent)
                                            <li>
                                                @if ($fContent->page_id == null)
                                                    <a href="{{ $fContent->url }}">{{ $fContent->tname }}</a>
                                                @else
                                                    <a
                                                        href="{{ url($fContent->page->url ?? '') }}">{{ $fContent->tname }}</a>
                                                @endif
                                            </li>
                                        @endforeach
                                    </ul>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="copyright-link">
                    <ul>
                        @foreach ($footer_navigation_bottom as $fContent)
                            <li>
                                @if ($fContent->page_id == null)
                                    <a href="{{ $fContent->url }}">{{ $fContent->tname }}</a>
                                @else
                                    <a href="{{ url($fContent->page->url ?? '') }}">{{ $fContent->tname }}</a>
                                @endif
                            </li>
                        @endforeach
                    </ul>
                </div>
            </div>
            <div class="footer-copyright-area">
                <div class="container">
                    <div class="footer-copyright">
                        <div class="copyright-text">
                            <p class="description">{{ $footerContent['copyright_text'] }}</p>
                        </div>
                        @if (!empty($footerContent['left_img']))
                            <div class="copyright-payment">
                                <img src="{{ asset($footerContent['left_img']) }}" alt="payment">
                            </div>
                        @endif
                    </div>
                </div>
            </div>
        </div>
    </footer>
@endif
