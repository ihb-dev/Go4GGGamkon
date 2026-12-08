@extends('frontend::layouts.app', ['bodyClass' => 'home-2'])
{{-- ...existing code... --}}

@section('content')
    @include('frontend::common.page-header', ['title' => __('All Categories')])

    <!-- All categories section start -->
    <section class="all-categories section_space-py">
        <div class="container">
            <div class="">
                <div class="all-categories-grid {{ $allCategories->isEmpty() ? 'd-block' : '' }}">
                    @forelse ($allCategories as $category)
                        <a href="{{ route('category.listing', $category->slug) }}" class="all-category-item">
                            <div class="icon">
                                <img src="{{ asset($category->image) }}" alt="{{ $category->name }}">
                            </div>
                            <div class="contents">
                                <h3>{{ $category->name }}</h3>
                                <p>{{ $category->listings_count }} {{ __('Offers') }}</p>
                            </div>
                        </a>
                    @empty
                        <x-luminous.no-data-found has-bg type="Categories" class="mt-3" />
                    @endforelse
                </div>
            </div>
        </div>
    </section>
    <!-- All categories section end -->
@endsection
