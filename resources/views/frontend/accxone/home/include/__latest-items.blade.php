@php
    $listingCategory = \App\Models\Listing::select('category_id')
        ->public()
        ->orderBy(DB::raw('MAX(created_at)'))
        ->groupBy('category_id')
        // ->whereNot('is_flash', 1)
        // ->whereNot('is_trending', 1)
        ->limit(4)
        ->pluck('category_id');
    $categories = \App\Models\Category::whereIn('id', $listingCategory)
        ->with([
            'listings' => function ($query) {
                $query->public()->latest()->take(5);
            },
        ])
        ->get();
@endphp


<!-- New listing section start -->
<section class="new-listing-section section_space-py">
    <div class="container">
        <div class="row title_mb aligbn-items-center">
            <div class="col-xxl-6 col-xl-6 col-lg-6">
                <div class="section-header">
                    <h2 class="section-title">{{ $data['title'] }}</h2>
                </div>
            </div>
            <div class="col-xxl-6 col-xl-6 col-lg-6">
                <div class="view-all-link text-md-end">
                    <a href="{{ route('search.listing', ['sort' => 'newest']) }}"
                        class="view-all-btn">{{ __('View All') }}</a>
                </div>
            </div>
        </div>
        <div class="row gy-30">
            @foreach ($categories as $category)
                <div class="col-xxl-3 col-xl-3 col-lg-4 col-md-6">
                    <div class="new-listing-item"
                        data-background="{{ themeAsset('images/bg-img/listing-card-bg-0' . $loop->iteration . '.png') }}">
                        <div class="card-head">
                            <div class="icon">
                                <i class="fi fi-ss-devices"></i>
                            </div>
                            <div class="title">
                                <h3>{{ $category->name }}</h3>
                            </div>
                        </div>
                        <div class="list-inner">
                            <ul class="list">
                                @foreach ($category->listings as $listing)
                                    <li>
                                        <a href="{{ $listing->url }}"><span class="chev"><i
                                                    class="fi fi-rr-angle-small-right"></i></span>
                                            {{ $listing->product_name }}</a>
                                    </li>
                                @endforeach
                            </ul>
                        </div>
                    </div>
                </div>
            @endforeach
        </div>
    </div>
</section>
<!-- New listing section end -->
