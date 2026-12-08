@isset($category)
    <a href="{{ $category->url }}" class="product-card {{ $class ?? '' }}">
        <div class="image-box">
            <img loading="lazy" src="{{ asset($category->image) }}" alt="{{ $category->name }}">
        </div>
        <div class="offers">
            <h6>{{ $category->sub_category_public_listings_sum_quantity }} {{ __('Offers') }}</h6>
        </div>
        <div class="game-name">
            <h4>{{ $category->name }}</h4>
        </div>
    </a>
@endisset
