@php
    if (!($selectedCategories = json_decode($data['category_id']))) {
        $categories = App\Models\Category::active()->trending()->limit(2)->get();
    } else {
        $categories = App\Models\Category::whereIn('id', $selectedCategories)->get();
    }

    $firstCategory = $categories->first();
    $secondCategory = $categories->skip(1)->first();
@endphp

<!-- Trending games start -->
@if ($firstCategory)
    <section class="trending-games section_space-py">
        <div class="container">
            <div class="section-header section-header-3 title_mb">
                <h2 class="section-title">{{ __('Trending :name', ['name' => $firstCategory->name ?? '']) }}</h2>
                <div class="view-all-button">
                    <a href="{{ route('category.listing', $firstCategory->slug) }}"
                        class="view-all-btn">{{ __('View All') }}</a>
                </div>
            </div>
            <div class="all-trending-games">
                <div class="row gy-4">
                    @foreach ($firstCategory->children ?? [] as $category)
                        @php
                            $category = $category->loadSum('subCategoryPublicListings', 'quantity');
                        @endphp
                        @if ($loop->index > 1)
                            @break
                        @endif
                        <div class="col-md-6">
                            @include('frontend::listings.include.category-block', [
                                'class' => 'product-card-2',
                            ])
                        </div>
                    @endforeach
                </div>
                <div class="best-selling-product-wrapper mt-4">
                    @foreach ($firstCategory->children ?? [] as $category)
                        @php
                            $category = $category->loadSum('subCategoryPublicListings', 'quantity');
                        @endphp
                        @includeWhen(
                            $loop->index > 1 && $loop->index <= 6,
                            'frontend::listings.include.category-block')
                    @endforeach
                </div>
            </div>
        </div>
    </section>
@endif
<!-- Trending games end -->
@if ($secondCategory)
    <!-- Trending streaming start  -->
    <section class="trending-streaming common-bg-color section_space-py">
        <div class="container">
            <div class="section-header section-header-3 title_mb">
                <h2 class="section-title">{{ __('Trending :name', ['name' => $secondCategory->name ?? '']) }}</h2>
                <div class="view-all-button">
                    <a href="{{ route('category.listing', $secondCategory->slug) }}"
                        class="view-all-btn">{{ __('View All') }}</a>
                </div>
            </div>
            <div class="best-selling-product-wrapper">
                @foreach ($secondCategory->children as $category)
                    @if ($loop->index > 4)
                        @break
                    @endif
                    @php
                        $category = $category->loadSum('subCategoryPublicListings', 'quantity');
                    @endphp
                    @include('frontend::listings.include.category-block')
                @endforeach
            </div>
        </div>
    </section>
    <!-- Trending streaming end  -->
@endif
