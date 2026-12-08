<!-- Best selling product start -->
@php
    $bestSellingCategory = App\Models\Category::with([
        'children' => function ($query) {},
    ])->find(json_decode($data['category_id'])[0] ?? null);
@endphp

<section class="best-selling-product section_space-py">
    <div class="container">
        <div class="section-header title_mb">
            <h2 class="section-title text-center">{{ $data['title'] }}</h2>
        </div>
        <div
            class="best-selling-product-wrapper {{ !count($bestSellingCategory->children ?? []) ? 'd-flex justify-content-center' : '' }}">
            @forelse ($bestSellingCategory->children ?? [] as $listingIndex => $category)
                @php
                    $category = $category->loadSum('subCategoryPublicListings', 'quantity');
                @endphp
                @include('frontend::listings.include.category-block', ['category' => $category])
            @empty
                <x-luminous.no-data-found type="{{ __('Best Selling Category') }}" />
            @endforelse
        </div>
    </div>
</section>
<!-- Best selling product end -->
