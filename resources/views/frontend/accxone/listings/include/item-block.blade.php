<div class="{{ isset($listingClass) ? $listingClass : 'col-xxl-3 col-xl-4 col-lg-4 col-md-6 col-sm-6' }}">
    <div class="single-product-item {{ isset($hasAnimation) ? 'wow img-custom-anim-top' : '' }}" data-wow-duration="1s"
        data-wow-delay="0.{{ isset($hasAnimation) ? $loop->index : 0 }}s">
        <div class="product-thumb">
            <a href="{{ $listing->url }}">
                <img loading="lazy" src="{{ $listing->thumbnail_url }}" alt="{{ $listing->product_name }}">
            </a>

            @if ($listing->is_trending)
                <div class="product-badge is-trading">
                    <span class="badge-icon">
                        <img src="{{ themeAsset('images/icon/trending.svg') }}" alt="Product Badge">
                    </span>
                </div>
            @endif
        </div>

        <div class="content-wrap">
            <div class="product-info">
                @if (!isset($isLatest))
                    <div class="product-rating">
                        <span class="icon">
                            <svg width="17" height="17" viewBox="0 0 17 17" fill="none"
                                xmlns="http://www.w3.org/2000/svg">
                                <path
                                    d="M8.75961 2.03984C8.69976 1.93667 8.61386 1.85102 8.5105 1.79149C8.40714 1.73196 8.28995 1.70062 8.17067 1.70062C8.0514 1.70062 7.93421 1.73196 7.83085 1.79149C7.72749 1.85102 7.64159 1.93667 7.58174 2.03984L5.73391 5.22486C5.66991 5.33502 5.58199 5.42941 5.47664 5.50105C5.37129 5.5727 5.2512 5.61978 5.12523 5.63882L1.66174 6.16171C1.08029 6.25022 0.876037 6.98418 1.32948 7.36001L3.90923 9.49652C4.14753 9.69465 4.25987 10.0072 4.20199 10.3115L3.52727 13.8553C3.50331 13.9812 3.51534 14.1113 3.562 14.2306C3.60865 14.3499 3.68802 14.4536 3.79099 14.5299C3.89396 14.6061 4.01635 14.6517 4.1441 14.6615C4.27185 14.6713 4.39976 14.6449 4.51314 14.5852L7.77442 12.8681C7.89661 12.8038 8.03261 12.7702 8.17067 12.7702C8.30874 12.7702 8.44474 12.8038 8.56693 12.8681L11.8282 14.5852C11.9416 14.6449 12.0695 14.6713 12.1972 14.6615C12.325 14.6517 12.4474 14.6061 12.5504 14.5299C12.6533 14.4536 12.7327 14.3499 12.7794 14.2306C12.826 14.1113 12.838 13.9812 12.8141 13.8553L12.1394 10.3115C12.1108 10.1619 12.1228 10.0073 12.1743 9.86399C12.2258 9.72064 12.3149 9.59374 12.4321 9.49652L15.0125 7.35933C15.4653 6.98486 15.2611 6.24954 14.6789 6.16171L11.2168 5.63882C11.0907 5.61988 10.9705 5.57284 10.865 5.50119C10.7595 5.42954 10.6715 5.3351 10.6074 5.22486L8.75961 2.03984Z"
                                    fill="#FFC107"></path>
                            </svg>
                        </span>
                        <span class="text">
                            {{ number_format($listing->average_rating ?? 0, 1) }}&nbsp;({{ $listing->total_reviews ?? 0 }})
                        </span>
                    </div>
                @else
                    <div></div>
                @endif

                <div class="product-wishlist">
                    <button class="wishlist-btn fav-button {{ isWishlisted($listing->id) ? 'stroked' : '' }}"
                        data-id="{{ $listing->id }}" type="button">
                        <svg width="20" height="20" viewBox="0 0 20 20" fill="none"
                            xmlns="http://www.w3.org/2000/svg">
                            <path
                                d="M10.0013 17.5L8.79297 16.4167C7.39019 15.1528 6.23047 14.0625 5.3138 13.1459C4.39714 12.2292 3.66797 11.4062 3.1263 10.6767C2.58464 9.94726 2.2063 9.27726 1.9913 8.66671C1.7763 8.05615 1.66852 7.43115 1.66797 6.79171C1.66797 5.48615 2.10547 4.39587 2.98047 3.52087C3.85547 2.64587 4.94575 2.20837 6.2513 2.20837C6.97352 2.20837 7.66102 2.36115 8.3138 2.66671C8.96658 2.97226 9.52908 3.40282 10.0013 3.95837C10.4735 3.40282 11.036 2.97226 11.6888 2.66671C12.3416 2.36115 13.0291 2.20837 13.7513 2.20837C15.0569 2.20837 16.1471 2.64587 17.0221 3.52087C17.8971 4.39587 18.3346 5.48615 18.3346 6.79171C18.3346 7.4306 18.2271 8.0556 18.0121 8.66671C17.7971 9.27782 17.4185 9.94782 16.8763 10.6767C16.3341 11.4056 15.6049 12.2287 14.6888 13.1459C13.7727 14.0631 12.613 15.1534 11.2096 16.4167L10.0013 17.5Z"
                                fill="#1E1D25" fill-opacity="0.3"></path>
                        </svg>
                    </button>
                </div>
            </div>

            <div class="product-contents">
                <h3 class="title">
                    <a href="{{ $listing->url }}">{{ $listing->product_name }}</a>
                </h3>

                <p class="author">
                    {{ __('By') }}
                    <a href="{{ route('seller.details', $listing->seller?->username ?? 404) }}">
                        <span>{{ $listing->seller?->username }}</span>
                    </a>
                    {{ __('in') }}
                    <a href="{{ route('category.listing', $listing->category->slug) }}">
                        <span>{{ $listing->category->name }}</span>
                    </a>
                </p>

                <div class="price-info">
                    <div class="price">
                        <span class="current-price">
                            {{ setting('currency_symbol', 'global') }}{{ number_format($listing->final_price, 2) }}
                        </span>

                        @if ($listing->discount_amount > 0)
                            <span class="old-price">
                                {{ setting('currency_symbol', 'global') }}{{ number_format($listing->price, 2) }}
                            </span>
                        @endif
                    </div>
                    <div class="offer">
                        <span class="offer-count">
                            {{ $listing->quantity }} {{ __('Offer') }}
                        </span>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
