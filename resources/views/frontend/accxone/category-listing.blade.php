@extends('frontend::layouts.app', ['bodyClass' => 'home-2'])
@section('title', $category->name ?? __('All Items'))
@section('meta_keywords', trim(setting('meta_keywords', 'meta')))
@section('meta_description', trim($category->description ?? setting('meta_description', 'meta')))

@section('content')
    @include('frontend::common.page-header', [
        'title' => $category?->name ? __(':category', ['category' => $category->name]) : __('All Items'),
    ])

    <!-- items filter section start -->
    <section class="all-items-section p-relative z-index-11 section_space-pT pb-30">
        <div class="container">
            <div class="row">
                <div class="col-xxl-12">
                    <div class="items-filter-wrapper">
                        <div class="category-bar">
                            @if (!$allCategories->isEmpty())
                                <a href="{{ route('all.listing') }}" class="cat-item {{ !$category ? 'active' : '' }}">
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
            <div class="best-selling-product-wrapper {{ !count($subCategories) ? 'd-flex justify-content-center' : '' }}">
                @forelse ($subCategories as $subCategory)
                    @include('frontend::listings.include.category-block', [
                        'category' => $subCategory,
                    ])
                @empty
                    <x-luminous.no-data-found type="{{ __('Subcategories') }}" has-bg="true" />
                @endforelse
            </div>
            <div class="common-pagination title_mt">
                {{ $subCategories->withQueryString()->links() }}
            </div>
        </div>
    </section>
    <!-- Best selling product end -->
@endsection
