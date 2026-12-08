@php
    $categories = \App\Models\Category::trending()
        ->whereKey(json_decode($data['category_id']))
        ->take(4)
        ->get();
@endphp
<!-- Trending product start -->
<section class="trending-product section_space-py"
    data-background="{{ themeAsset('images/bg-img/trending-product-bg.png') }}">
    <div class="container">
        <div class="section-header title_mb">
            <h2 class="section-title section-title-white">{{ $data['title'] }}</h2>
        </div>
        <div class="trending-product-cards">
            <div class="row g-4 trending-product-cards-row">
                @forelse ($categories as $category)
                    <div class="col-sm-6 col-lg-4 col-xl-3 trending-product-cards-col">
                        <div class="trending-product-card">
                            <div class="title-icon">
                                <div class="icon">
                                    <img src="{{ asset($category->image) }}" alt="">
                                </div>
                                <h6>{{ $category->name }}</h6>
                            </div>
                            <div class="products-lists">
                                @foreach ($category->children()->take(5)->withSum('subCategoryPublicListings', 'quantity')->get() as $category)
                                    <div class="product-list">
                                        <a href="{{ $category->url }}" class="product-list-card">
                                            <h5>{{ $category->name }}</h5>
                                            <p>{{ $category->sub_category_public_listings_sum_quantity ?? 0 }}</p>
                                        </a>
                                    </div>
                                @endforeach
                            </div>
                            <div class="view-all-btn">
                                <a href="{{ route('search.listing', ['category' => $category->slug, 'sort' => 'trending']) }}"
                                    class="primary-button">
                                    <span>View All</span>
                                </a>
                            </div>
                        </div>
                    </div>
                @empty
                    <x-luminous.no-data-found type="{{ __('Trending Items') }}" class="is-light mt-3" />
                @endforelse
            </div>
        </div>
    </div>
</section>
<!-- Trending product end -->
