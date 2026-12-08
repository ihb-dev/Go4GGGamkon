@php
    if (!isset($data)) {
        $data = getLandingData('testimonials');
    }
    $testimonials = App\Models\Testimonial::query()->where('locale', 'en')->get();
@endphp
<!-- Testimonial section start -->
<section class="td-testimonial-section section_space-py {{ isset($bgClass) ? $bgClass : '' }}">
    <div class="container">
        <div class="section-header section-header-3 title_mb">
            <h2 class="section-title">{!! highlightColor($data['testimonial_title']) !!}</h2>
            @if ($testimonials->isNotEmpty())
                <div class="view-all-button">
                    <div class="testimonial-slider-navs d-flex gap-3 justify-content-md-end">
                        <button class="testimonial-nav-btn testimonial-btn-prev"><i
                                class="fi fi-rr-angle-small-left"></i></button>
                        <button class="testimonial-nav-btn testimonial-btn-next"><i
                                class="fi fi-rr-angle-small-right"></i></button>
                    </div>
                </div>
            @endif
        </div>
        <div class="row">
            <div class="col-xxl-12">
                <div class="testimonial-slider pb-30 p-relative">
                    <div class="swiper testimonial_active">
                        <div
                            class="swiper-wrapper {{ $testimonials->isEmpty() ? 'd-flex justify-content-center' : '' }}">
                            @forelse ($testimonials as $testimonial)
                                @php
                                    $testimonial = $testimonial->translated;
                                @endphp
                                <div class="swiper-slide">
                                    <div class="testimonial-item">
                                        <div class="testimonial-top">
                                            <div class="testimonial-quote">
                                                <img src="{{ themeAsset('images/icon/quote.svg') }}" alt="Quote">
                                            </div>
                                            <div class="rating-icons">
                                                @for ($i = 0; $i < ($testimonial->star ?? 5); $i++)
                                                    <span><a href="#"><i class="fi fi-ss-star"></i></a></span>
                                                @endfor
                                            </div>
                                        </div>
                                        <div class="item-contents">
                                            <p class="description">{{ $testimonial->message }}</p>
                                        </div>
                                        <div class="admin-user">
                                            <div class="user-thumb">
                                                <img src="{{ asset($testimonial->picture ?? 'assets/images/clients/default.png') }}"
                                                    alt="{{ $testimonial->name }}">
                                            </div>
                                            <div class="user-contents">
                                                <h4 class="title">{{ $testimonial->name }}</h4>
                                                <span class="designation">{{ $testimonial->designation }}</span>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            @empty
                                <x-luminous.no-data-found type="{{ __('Testimonials') }}" />
                            @endforelse
                        </div>
                    </div>

                </div>
            </div>
            <div class="col-12">
                @if ($testimonials->isNotEmpty())
                    <div class="slider-pagination-wrapper td-slider-pagination">
                        <div class="slider-pagination mt-30 justify-content-center"></div>
                    </div>
                @endif
            </div>
        </div>
    </div>
</section>
<!-- Testimonial section end -->
