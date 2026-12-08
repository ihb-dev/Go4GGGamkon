@php
    if (!$data) {
        $data = getLandingData('hero');
    }
    $categories = App\Models\Category::withCount('listings')
        ->isCategory()
        ->whereHas('listings', function ($query) {
            $query->where('status', 'active');
        })
        ->orderBy('listings_count', 'desc')
        ->take(10)
        ->get();
@endphp
<!-- hero area start -->
@push('css')
    <link rel="preload" as="image" href="{{ asset($data['background_image']) }}">
    <link rel="preload" as="image" href="{{ asset($data['hero_avatar']) }}">
@endpush
<section class="hero-area" data-background="{{ asset($data['background_image']) }}">
    <div class="container">
        <div class="full-hero-area">
            <div class="row gy-5 align-items-center">
                <div class="col-lg-7">
                    <div class="hero-left">
                        <div class="hero-left-content">
                            <h1 class="website-title">
                                {!! highlightColor($data['hero_title']) !!}
                            </h1>
                            <p class="website-description">
                                {{ $data['hero_description'] }}
                            </p>
                            <div class="hero-stats">
                                <div class="positive-review">
                                    <div class="left-content">
                                        <img src="{{ asset($data['hero_user']) }}" alt="User">
                                    </div>
                                    <div class="right-content">
                                        <h6>{{ $data['all_users_count'] ?? '500+' }}</h6>
                                        <p>{{ $data['all_users_text'] ?? 'All User' }}</p>
                                    </div>
                                </div>
                                <div class="positive-review">
                                    <div class="left-content">
                                        <img src="{{ asset($data['positive_review_icon']) }}" alt="Positive Review">
                                    </div>
                                    <div class="right-content">
                                        <h6>{{ $data['positive_review_count'] ?? '200+' }}</h6>
                                        <p>{{ $data['positive_review_text'] ?? 'Positive Review' }}</p>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-lg-5">
                    <div class="hero-right">
                        <div class="hero-right-content">
                            <div class="hero-img">
                                <img src="{{ asset($data['hero_avatar']) }}" alt="Hero Avatar">
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="category-area">
                <div class="swiper myCategorySwiper">
                    <div class="swiper-wrapper">
                        @foreach ($categories ?? [] as $category)
                            <div class="swiper-slide">
                                <a href="{{ route('category.listing', ['category' => $category->slug]) }}"
                                    class="category-card">
                                    <div class="icon-img">
                                        <img src="{{ asset($category->image) }}" alt="{{ $category->name }}">
                                    </div>
                                    <div class="category-content">
                                        <h6>{{ $category->name }}</h6>
                                    </div>
                                </a>
                            </div>
                        @endforeach
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>
<!-- hero area end -->
