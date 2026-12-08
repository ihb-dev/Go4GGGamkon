@extends('frontend::layouts.app', ['bodyClass' => 'home-2'])
@section('title')
    {{ $category->name ?? __('All Categories') }}
@endsection
@section('meta_keywords')
    {{ trim(setting('meta_keywords', 'meta')) }}
@endsection
@section('meta_description')
    {{ trim(setting('meta_description', 'meta')) }}
@endsection

@section('content')
    @include('frontend::common.page-header', [
        'title' => __('Search Result of :query', ['query' => request('q')]),
    ])
    <!-- items filter section start -->
    <section class="all-items-section p-relative z-index-11 section_space-pT pb-30">
        <div class="container">
            <div class="row">
                <div class="col-xxl-12">
                    <div class="items-filter-wrapper">
                        <div class="category-bar">
                            @if (!$allCategories->isEmpty())
                                <a href="{{ route('search.listing', array_merge(request()->query(), ['category' => null])) }}"
                                    class="cat-item {{ !request('category') ? 'active' : '' }}">
                                    <span class="icon"><i class="fi fi-ss-apps"></i></span>
                                    <span class="text">{{ __('All') }}</span>
                                </a>
                            @endif

                            @foreach ($allCategories as $index => $categoryData)
                                <a href="{{ route('search.listing', array_merge(request()->query(), ['category' => $categoryData->slug])) }}"
                                    class="cat-item {{ $categoryData->slug == request('category') ? 'active' : '' }}">
                                    <span class="icon">
                                        <img src="{{ asset($categoryData->image) }}" alt="{{ $categoryData->name }}">
                                    </span>
                                    <span class="text">{{ $categoryData->name }}</span>
                                </a>
                            @endforeach
                        </div>

                        <form class="filter-bar all-games-filter-form" method="get" action="{{ url()->current() }}">
                            <input type="hidden" name="q" value="{{ request('q') }}">
                            @if (request('category'))
                                <input type="hidden" name="category" value="{{ request('category') }}">
                            @endif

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

    <!-- Best selling product start -->
    <section class="best-selling-product section_space-py">
        <div class="container">
            <div class="row g-4">
                @foreach ($listings as $listing)
                    @include('frontend::listings.include.item-block', [
                        'listing' => $listing,
                        'hasAnimation' => true,
                        'loop' => $loop,
                    ])
                @endforeach
            </div>
            @if (!count($listings))
                <x-luminous.no-data-found type="{{ __('Results') }}" has-bg="true" />
            @endif
            <div class="common-pagination title_mt">
                {{ $listings->withQueryString()->links() }}
            </div>
        </div>
    </section>
    <!-- Best selling product end -->
@endsection
@push('js')
    <script>
        'use strict';

        $(document).on('change', '.all-games-filter-form select', function() {
            $(this).closest('form').submit();
        })
    </script>
@endpush
