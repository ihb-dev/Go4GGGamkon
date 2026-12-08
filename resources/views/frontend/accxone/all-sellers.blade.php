@extends('frontend::layouts.app', ['bodyClass' => 'home-2'])
@section('title')
    {{ __('All Sellers') }}
@endsection
@section('meta_keywords')
    {{ trim(setting('meta_keywords', 'meta')) }}
@endsection
@section('meta_description')
    {{ trim(setting('meta_description', 'meta')) }}
@endsection

@section('content')
    @include('frontend::common.page-header', ['title' => __('All Sellers')])
    <section class="all-sellers section_space-py">
        <div class="container">
            <div class="row justify-content-center gy-30">
                <div class="col-xxl-12">
                    <div class="all-sellers-filters mb-30">
                        <form action="" id="sellerSearchForm">
                            <div class="row gy-3 justify-content-between align-items-center">
                                <div class="col-xxl-6 col-xl-6 col-lg-6 col-md-8 col-sm-7">
                                    <div class="filter-search">
                                        <input type="text" placeholder="Search seller" name="q"
                                            value="{{ request('q') }}">
                                        <button type="submit" class="primary-button">
                                            <span class="btn-icon">
                                                <svg width="16" height="16" viewBox="0 0 16 16" fill="none"
                                                    xmlns="http://www.w3.org/2000/svg">
                                                    <g clip-path="url(#clip0_2137_111)">
                                                        <path
                                                            d="M11.6654 11.6667L14.6654 14.6667M13.332 7.33337C13.332 5.74207 12.6999 4.21595 11.5747 3.09073C10.4495 1.96551 8.92333 1.33337 7.33203 1.33337C5.74073 1.33337 4.21461 1.96551 3.08939 3.09073C1.96417 4.21595 1.33203 5.74207 1.33203 7.33337C1.33203 8.92467 1.96417 10.4508 3.08939 11.576C4.21461 12.7012 5.74073 13.3334 7.33203 13.3334C8.92333 13.3334 10.4495 12.7012 11.5747 11.576C12.6999 10.4508 13.332 8.92467 13.332 7.33337Z"
                                                            stroke="white" stroke-width="1.5" stroke-linecap="round"
                                                            stroke-linejoin="round" />
                                                    </g>
                                                    <defs>
                                                        <clipPath id="clip0_2137_111">
                                                            <rect width="16" height="16" fill="white" />
                                                        </clipPath>
                                                    </defs>
                                                </svg>
                                            </span>
                                        </button>
                                    </div>
                                </div>
                                <div class="col-xxl-4 col-xl-6 col-lg-6 col-md-4 col-sm-5">
                                    <div class="filter-options d-flex justify-content-md-end">
                                        <div class="default-select w-100">
                                            <select class="defaultselect2" id="searchForm" name="sort">
                                                <option value="">{{ __('Select Sort') }}</option>
                                                <option @selected(request('sort') == 'newest') value="newest" selected="">
                                                    {{ __('Newest') }}</option>
                                                <option @selected(request('sort') == 'oldest') value="oldest">{{ __('Oldest') }}
                                                </option>
                                                <option @selected(request('sort') == 'popular') value="popular">{{ __('Popular') }}
                                                </option>
                                                <option @selected(request('sort') == 'best-seller') value="best-seller">
                                                    {{ __('Best Sellers') }}</option>
                                                <option @selected(request('sort') == 'rated') value="rated">{{ __('Best Rated') }}
                                                </option>
                                            </select>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
            <div class="row gy-30">
                @forelse ($sellers as $seller)
                    <div class="col-xxl-3 col-xl-4 col-lg-4 col-md-6">
                        @include('frontend::seller.seller-card', ['seller' => $seller])
                    </div>
                @empty
                    <x-luminous.no-data-found type="Seller" />
                @endforelse
            </div>
        </div>
        {{ $sellers->withQueryString() }}
    </section>
@endsection
@push('js')
    <script>
        'use strict';
        $(document).on('change', '#sellerSearchForm select', function() {
            $('#sellerSearchForm').submit();
        })
    </script>
@endpush
