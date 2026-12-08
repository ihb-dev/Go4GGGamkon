@extends('frontend::layouts.app', ['bodyClass' => 'home-2'])
@section('title', $category->name ?? __('All Items'))
@section('meta_keywords', trim(setting('meta_keywords', 'meta')))
@section('meta_description', trim($category->description ?? setting('meta_description', 'meta')))

@section('content')
    @include('frontend::common.page-header', [
        'title' => __('All Items'),
    ])
    <!-- items filter section start -->
    <section class="all-items-section p-relative z-index-11 section_space-pT pb-30">
        <div class="container">
            <div class="row">
                <div class="col-xxl-12">
                    <div class="items-filter-wrapper">
                        <div class="category-bar">
                            @if (!$allCategories->isEmpty())
                                <a href="{{ route('all.listing') }}" class="cat-item {{ !isset($category) ? 'active' : '' }}">
                                    <span class="icon"><i class="fi fi-ss-apps"></i></span>
                                    <span class="text">{{ __('All') }}</span>
                                </a>
                            @endif
                            @foreach ($allCategories as $index => $categoryData)
                                <a href="{{ route('category.listing', $categoryData->slug) }}"
                                    class="cat-item {{ $categoryData->slug == $reqCat?->slug || $categoryData->id == $reqCat?->parent_id ? 'active' : '' }}">
                                    <span class="icon">
                                        <img src="{{ asset($categoryData->image) }}" alt="{{ $categoryData->name }}">
                                    </span>
                                    <span class="text">{{ $categoryData->name }}</span>
                                </a>
                            @endforeach
                        </div>
                        <form class="filter-bar all-games-filter-form">
                            <div class="price-range-option">
                                <div class="price-range">
                                    <h6 class="label">{{ __('Price Range') }}:</h6>
                                    <div class="price-range-values">
                                        <div class="range-item">
                                            <span class="small-label">{{ __('Min') }}</span>
                                            <div class="input-value">
                                                <input type="number" name="min_price" value="{{ request('min_price') }}"
                                                    placeholder="$0">
                                            </div>
                                        </div>
                                        <span class="dash">—</span>
                                        <div class="range-item">
                                            <span class="small-label">{{ __('Max') }}</span>
                                            <div class="input-value">
                                                <input type="number" name="max_price" value="{{ request('max_price') }}"
                                                    placeholder="$1000">
                                            </div>
                                        </div>
                                    </div>
                                    <button type="submit" class="apply-btn primary-button">
                                        <span class="btn-text">{{ __('Apply') }}</span>
                                    </button>
                                </div>
                            </div>

                            <div class="right-options">
                                <div class="default-select">
                                    <select class="defaultselect2" name="per_page">
                                        <option value="">{{ __('Per Page') }}</option>
                                        @foreach (range(10, 40, 5) as $pageNo)
                                            <option @selected(request('per_page') == $pageNo) value="{{ $pageNo }}">
                                                {{ $pageNo }}</option>
                                        @endforeach
                                    </select>
                                </div>

                                <div class="default-select">
                                    <select class="defaultselect2" name="sort">
                                        <option @selected(request('sort') == '') value="">{{ __('Sort by') }}</option>
                                        <option @selected(request('sort') == 'newest') value="newest">{{ __('Newest') }}</option>
                                        <option @selected(request('sort') == 'oldest') value="oldest">{{ __('Oldest') }}</option>
                                        <option @selected(request('sort') == 'max-to-min') value="max-to-min">{{ __('Max to Min') }}
                                        </option>
                                        <option @selected(request('sort') == 'min-to-max') value="min-to-max">{{ __('Min to Max') }}
                                        </option>
                                        <option @selected(request('sort') == 'trending') value="trending">{{ __('Trending') }}</option>
                                        <option @selected(request('sort') == 'best-rated') value="best-rated">{{ __('Best Rated') }}
                                        </option>
                                        <option @selected(request('sort') == 'flash-sale') value="flash-sale">{{ __('Flash Sale') }}
                                        </option>
                                    </select>
                                </div>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
        <div class="all-items-bg" data-background="{{ themeAsset('images/bg-img/items-filter-bg.png') }}"></div>
    </section>
    <!-- items filter section end -->
    @if (setting('flash_sale_status', 'flash_sale') == '1' &&
            (($flashSellListing = \App\Models\Listing::public()->where('is_flash', true)->latest()->get())->count() > 0 &&
                now()->parse(setting('flash_sale_start_date', 'flash_sale'))->lte(now()) &&
                now()->parse(setting('flash_sale_end_date', 'flash_sale'))->gte(now())))
        @php
            $diffInSeconds = now()->parse(setting('flash_sale_end_date', 'flash_sale'))->diffInSeconds() * -1;
            $days = floor($diffInSeconds / (3600 * 24));
            $hours = floor(($diffInSeconds % (3600 * 24)) / 3600);
            $minutes = floor(($diffInSeconds % 3600) / 60);
            $seconds = $diffInSeconds % 60;
            $timerText = sprintf('%02d d %02d : %02d : %02d', $days, $hours, $minutes, $seconds);
        @endphp
        <!-- Flash sale start -->
        <section class="flash-sale-section p-relative section_space-py">
            <div class="container">
                <div class="flash-sale-heading title_mb">
                    <div class="row gy-2 aligns-items-center">
                        <div class="col-xxl-6 col-xl-6 col-lg-6 col-md-4">
                            <div class="left-side">
                                <div class="flash-fire">
                                    <img src="{{ themeAsset('images/flash-sale/fire.gif') }}" alt="Fire Gif">
                                </div>
                                <div class="section-header">
                                    <h2 class="section-title">{{ __('Flash Sale') }}</h2>
                                </div>
                            </div>
                        </div>
                        <div class="col-xxl-6 col-xl-6 col-lg-6 col-md-8">
                            <div class="d-flex justify-content-md-end">
                                <div class="flash-sale-one"
                                    data-background="{{ themeAsset('images/flash-sale/flash-bg-01.png') }}">
                                    <div class="offer-icon">
                                        <svg width="20" height="20" viewBox="0 0 20 20" fill="none"
                                            xmlns="http://www.w3.org/2000/svg">
                                            <g clip-path="url(#clip0_2385_606)">
                                                <path
                                                    d="M10 20C15.5214 20 20 15.5214 20 10C20 4.47856 15.5214 0 10 0C4.47856 0 0 4.47856 0 10C0 15.5214 4.47856 20 10 20ZM9.28569 4.28572C9.28569 3.89285 9.60713 3.57142 10 3.57142C10.3929 3.57142 10.7143 3.89285 10.7143 4.28572V9.65715L14.0179 12.3C14.325 12.5464 14.375 12.9964 14.1286 13.3036C13.9893 13.4786 13.7822 13.5714 13.5714 13.5714C13.4143 13.5714 13.2571 13.5214 13.125 13.4143L9.55359 10.5572C9.38574 10.4214 9.28575 10.2179 9.28575 10V4.28572H9.28569Z"
                                                    fill="white" />
                                            </g>
                                            <defs>
                                                <clipPath id="clip0_2385_606">
                                                    <rect width="20" height="20" fill="white" />
                                                </clipPath>
                                            </defs>
                                        </svg>
                                    </div>
                                    <div class="flash-countdown">
                                        <div class="time-block">
                                            <span class="time-number" id="days">{{ $days }}</span>
                                            <span class="time-label">{{ __('Days') }}</span>
                                        </div>
                                        <div class="time-block">
                                            <span class="time-number" id="hours">{{ $hours }}</span>
                                            <span class="time-label">{{ __('Hours') }}</span>
                                        </div>
                                        <div class="time-block">
                                            <span class="time-number" id="minutes">{{ $minutes }}</span>
                                            <span class="time-label">{{ __('Minutes') }}</span>
                                        </div>
                                        <div class="time-block">
                                            <span class="time-number" id="seconds">{{ $seconds }}</span>
                                            <span class="time-label">{{ __('Seconds') }}</span>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="flash-sale-items">
                    <div class="swiper flash_sale_active">
                        <div class="swiper-wrapper">
                            @foreach ($flashSellListing as $listing)
                                <div class="swiper-slide">
                                    <div class="flash-sale-product">
                                        <div class="product-thumb">
                                            <a href="{{ $listing->url }}">
                                                <img src="{{ $listing->thumbnail_url }}" alt="product">
                                            </a>
                                            @if ($listing->is_trending)
                                                <div class="product-badge is-trading">
                                                    <span class="badge-icon">
                                                        <img src="{{ themeAsset('images/icon/trending.svg') }}"
                                                            alt="Product Badge">
                                                    </span>
                                                </div>
                                            @endif
                                        </div>
                                        <div class="product-contents">
                                            <h3 class="title">
                                                <a href="{{ $listing->url }}">{{ $listing->product_name }}</a>
                                            </h3>
                                            <p class="author">
                                                By <span>{{ $listing->seller->username }}</span> in
                                                <span>{{ $listing->category?->name }}</span>
                                            </p>
                                            <div class="price-info">
                                                <div class="price">
                                                    <span class="current-price">
                                                        {{ setting('currency_symbol', 'global') }}{{ number_format($listing->final_price, 2) }}
                                                    </span>

                                                    @if ($listing->discount_amount > 0)
                                                        <span class="old-price">
                                                            {{ setting('currency_symbol', 'global') }}{{ number_format($listing->price, 2) }}
                                                        </span>
                                                    @endif
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            @endforeach
                        </div>
                        <div class="slider-pagination-wrapper td-slider-pagination mt-35">
                            <div class="slider-pagination justify-content-center"></div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="flash-sale-shapes">
                <div class="shape-one d-none d-md-block">
                    <img src="{{ themeAsset('images/flash-sale/shape-01.png') }}" alt="shape">
                </div>
                <div class="shape-two d-none d-md-block">
                    <img src="{{ themeAsset('images/flash-sale/shape-02.png') }}" alt="shape">
                </div>
                <div class="shape-three d-none d-md-block">
                    <img src="{{ themeAsset('images/flash-sale/shape-03.png') }}" alt="shape">
                </div>
            </div>
        </section>
        <!-- Flash sale end -->
    @endif
    <!-- Best selling product start -->
    <section class="all-product-section festive-fennec-bg section_space-py">
        <div class="container">
            <div class="row gy-30">
                @forelse ($listings as $listing)
                    @include('frontend::listings.include.item-block', [
                        'listing' => $listing,
                    ])
                @empty
                    <x-luminous.no-data-found type="{{ __('Items') }}" has-bg="true" />
                @endforelse
            </div>
            <div class="common-pagination title_mt">
                {{ $listings->withQueryString()->links() }}
            </div>
        </div>
    </section>
    <!-- Best selling product end -->
@endsection
