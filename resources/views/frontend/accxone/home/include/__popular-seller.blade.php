<!-- popular seller start -->
@php
    $popularSeller = \App\Models\User::popular()->withCount('listings')->get();
@endphp
<!-- Popular seller start  -->
<section class="popular-seller p-relative section_space-py {{ isset($bgClass) ? $bgClass : '' }}" id="popularSeller">
    <div class="container fix">
        <div class="row justify-content-center">
            <div class="col-xxl-6 col-xl-6 col-lg-6">
                <div class="section-header section-header-3 title_mb">
                    <h2 class="section-title section-title-white">{{ $data['title'] ?? __('Popular Sellers') }}</h2>
                </div>
            </div>
        </div>

        <div class="popular-seller-main">
            <div class="swiper popular_sellers_active o-visible p-relative">
                <div class="swiper-wrapper {{ $popularSeller->isEmpty() ? 'd-flex justify-content-center' : '' }}">
                    @forelse ($popularSeller as $seller)
                        @php
                            $rating = (float) ($seller->avg_rating ?? 0);
                            $fullStars = (int) floor($rating);
                            $hasHalfStar = $rating - $fullStars >= 0.5;
                        @endphp
                        <div class="swiper-slide">
                            <a href="{{ route('seller.details', $seller->username) }}">
                                <div class="popular-seller-card">
                                    <div class="seller-header">
                                        <div class="avatar">
                                            <img loading="lazy" src="{{ $seller->avatar_path }}"
                                                alt="{{ $seller->username }}" />
                                        </div>
                                        <div class="seller-info">
                                            <h3 class="seller-name">{{ $seller->username }}</h3>
                                            @if ($seller->portfolio)
                                                <span class="seller-level">
                                                    {{ $seller->portfolio->portfolio_name }}
                                                    <span class="level-icon">
                                                        <i class="fi fi-ss-badge"></i>
                                                    </span>
                                                </span>
                                            @endif
                                        </div>
                                    </div>

                                    <div class="seller-stats">
                                        <div class="stat">
                                            <div class="rating">
                                                <div class="stars small">
                                                    @for ($i = 1; $i <= 5; $i++)
                                                        @if ($i <= $fullStars)
                                                            <i class="fa-solid fa-star"></i>
                                                        @elseif ($hasHalfStar && $i == $fullStars + 1)
                                                            <i class="fa-solid fa-star-half-stroke"></i>
                                                        @else
                                                            <i class="fa-regular fa-star"></i>
                                                        @endif
                                                    @endfor
                                                </div>
                                                <div class="number">
                                                    <strong>{{ number_format($rating, 1) }}</strong>
                                                </div>
                                            </div>

                                            <span class="label">{{ __('Items Sold:') }}
                                                <strong>{{ $seller->total_sold ?? 0 }}</strong></span>
                                        </div>

                                        <div class="stat stat-right">
                                            <h5 class="success-rate">{{ $seller->order_success_rate ?? 0 }}%</h5>
                                            <span class="label">{{ __('Success Rate') }}</span>
                                        </div>
                                    </div>
                                </div>
                            </a>
                        </div>
                    @empty
                        <x-luminous.no-data-found class="mt-3 is-light" type="{{ __('Popular Sellers') }}" />
                    @endforelse
                </div>

                @if ($popularSeller->isNotEmpty())
                    <div class="popular-sellers-navs d-flex gap-3 justify-content-md-end">
                        <button class="popular-sellers-nav-btn popular-btn-prev" type="button">
                            <i class="fi fi-rr-angle-small-left"></i>
                        </button>
                        <button class="popular-sellers-nav-btn popular-btn-next" type="button">
                            <i class="fi fi-rr-angle-small-right"></i>
                        </button>
                    </div>
                @endif
            </div>
        </div>

        @if ($popularSeller->isNotEmpty())
            <div class="slider-pagination-wrapper">
                <div class="popular-sellers-pagination justify-content-center"></div>
            </div>
        @endif
    </div>

    <div class="popular-seller-bg">
        <img src="{{ themeAsset('images/bg-img/best-seller-bg.png') }}" alt="Popular seller bg">
    </div>
</section>
<!-- Popular seller end  -->
<!-- popular seller end -->
