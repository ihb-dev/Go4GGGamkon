{{-- filepath: e:\laragon\www\gamkon\resources\views\frontend\accxone\listings\details.blade.php --}}
@extends('frontend::layouts.app', ['bodyClass' => 'home-2'])
@section('title')
    {{ __($listing->product_name) . ' - ' . setting('site_title') }}
@endsection
@section('meta_keywords')
    {{ trim(setting('meta_keywords', 'meta')) }}
@endsection
@section('meta_description')
    {{ trim(setting('meta_description', 'meta')) }}
@endsection
@section('content')
    <!-- items details section start -->
    <section class="items-details-section section_space-py">
        <div class="container">
            <div class="row gy-50">
                <div class="col-xxl-8 col-xl-8 col-lg-8">
                    <div class="items-details-main">
                        <div class="product-section">
                            <div class="item-details-image-box">
                                <div class="swiper item-details-active">
                                    <div class="swiper-wrapper">
                                        <div class="swiper-slide">
                                            <div class="item-details-image">
                                                <img src="{{ asset($listing->thumbnail) }}"
                                                    alt="{{ $listing->product_name }}">
                                            </div>
                                        </div>
                                        @foreach ($listing->images as $index => $image)
                                            <div class="swiper-slide">
                                                <div class="item-details-image">
                                                    <img src="{{ asset($image->image_path) }}"
                                                        alt="{{ $listing->product_name }} Slide {{ $index + 1 }}">
                                                </div>
                                            </div>
                                        @endforeach
                                    </div>
                                </div>
                            </div>
                            <div class="item-details-actions-top">
                                <div class="item-details-small-image-wrapper">
                                    <div class="swiper item-small-nav">
                                        <div class="swiper-wrapper">
                                            <div class="swiper-slide">
                                                <div class="item-details-small-image">
                                                    <img src="{{ asset($listing->thumbnail) }}"
                                                        alt="{{ $listing->product_name }}">
                                                </div>
                                            </div>
                                            @foreach ($listing->images as $index => $image)
                                                <div class="swiper-slide">
                                                    <div class="item-details-small-image">
                                                        <img src="{{ asset($image->image_path) }}"
                                                            alt="{{ $listing->product_name }} Thumb {{ $index + 1 }}">
                                                    </div>
                                                </div>
                                            @endforeach
                                        </div>
                                    </div>
                                </div>
                                <div class="product-actions">
                                    <button class="p-action-btn wish {{ $isWishlisted ? 'active' : '' }}">
                                        <span class="icon"><i class="fi fi-ss-heart"></i></span>
                                        <span
                                            class="text wishlist-text">{{ $isWishlisted ? __('Wishlisted') : __('Wishlist') }}</span>
                                    </button>
                                    <button class="p-action-btn share-btn">
                                        <span class="icon"><i class="fi fi-ss-share"></i></span>
                                        <span class="text">{{ __('Share') }}</span>
                                    </button>
                                </div>
                            </div>
                            <div class="item-details-info">
                                <div class="delivery-info">
                                    <div class="delivery-item">
                                        <div class="label">
                                            <strong>{{ __('Delivery Method') }}:</strong>
                                        </div>
                                        <div class="status">
                                            <span class="icon"><i class="fi fi-rr-bolt"></i></span>
                                            <span class="text">{{ ucwords($listing->delivery_method) ?? 'Auto' }}</span>
                                        </div>
                                    </div>
                                    <div class="delivery-item">
                                        <div class="label">
                                            <strong>{{ __('Delivery Speed') }}:</strong>
                                        </div>
                                        <div class="status">
                                            <span class="icon"><i class="fi fi-rr-tachometer-alt-fastest"></i></span>
                                            <span
                                                class="text">{{ $listing->delivery_method == 'auto' ? __('Instant') : $listing->delivery_speed . ' ' . $listing->delivery_speed_unit }}</span>
                                        </div>
                                    </div>
                                </div>

                                <div class="price-section">
                                    <h1 class="product-title">{{ $listing->product_name }}</h1>
                                    <div>
                                        <span class="current-price">{{ amountWithCurrency($listing->final_price) }}</span>
                                        @if ($listing->discount_value > 0)
                                            <span class="old-price">{{ amountWithCurrency($listing->price) }}</span>
                                        @endif
                                    </div>
                                </div>

                                <div class="details-section">
                                    <h3 class="line-title">{{ __('Details') }}:</h3>
                                    {!! $listing->description !!}
                                </div>
                            </div>
                        </div>

                        <h3 class="line-title">{{ __('Product Reviews') }}</h3>
                        <div class="reviews-section">
                            <!-- Review summary -->
                            @if ($listing->total_reviews > 0)
                                <div class="reviews-summary">
                                    <div class="rating-box">
                                        <h2>{{ number_format($listing->average_rating, 1) }}</h2>
                                        <div class="stars">
                                            @for ($i = 1; $i <= 5; $i++)
                                                @if (round($listing->average_rating) >= $i)
                                                    <i class="fa-solid fa-star"></i>
                                                @else
                                                    <i class="fa-regular fa-star"></i>
                                                @endif
                                            @endfor
                                        </div>
                                        <p class="review-count">{{ $listing->total_reviews }} {{ __('reviews') }}</p>
                                    </div>
                                    <div class="rating-breakdown">
                                        <h4 class="title">{{ __('Rating Breakdown') }}</h4>
                                        @for ($i = 5; $i >= 1; $i--)
                                            @php
                                                $ratingCount = $listing
                                                    ->approvedReviews()
                                                    ->where('rating', $i)
                                                    ->count();
                                                $percentage =
                                                    $listing->total_reviews > 0
                                                        ? ($ratingCount / $listing->total_reviews) * 100
                                                        : 0;
                                            @endphp
                                            <div class="rating-row">
                                                <span>{{ $i }}</span>
                                                <div class="bar">
                                                    <div style="width: {{ $percentage }}%;"></div>
                                                </div>
                                            </div>
                                        @endfor
                                    </div>
                                </div>
                            @endif

                            <!-- Review items -->
                            <div class="row gy-3" id="reviewContainer">
                                @forelse($listing->approvedReviews()->get() as $review)
                                    <div class="col-xxl-12">
                                        <div class="review-card">
                                            <div class="review-header">
                                                <div class="user-info">
                                                    <img src="{{ $review->buyer?->avatar_path ?? asset('assets/global/images/avatar.png') }}"
                                                        alt="{{ $review->buyer?->username }}">
                                                    <div>
                                                        <h5>{{ $review->buyer?->username }}</h5>
                                                        <span>{{ $review->created_at->format('M d, Y') }}</span>
                                                    </div>
                                                </div>
                                                <div class="right-info">
                                                    <div class="stars small">
                                                        @for ($i = 1; $i <= 5; $i++)
                                                            @if ($review->rating >= $i)
                                                                <i class="fa-solid fa-star"></i>
                                                            @else
                                                                <i class="fa-regular fa-star"></i>
                                                            @endif
                                                        @endfor
                                                    </div>
                                                    @if (auth()->check() && $user->id == $listing->seller_id)
                                                        <button class="report-btn" data-bs-toggle="modal"
                                                            data-bs-target="#flgReasonModal"
                                                            data-id="{{ encrypt($review->id) }}">{{ __('Report') }}</button>
                                                    @endif
                                                </div>
                                            </div>
                                            <p class="review-text">{{ $review->review }}</p>

                                            @if ($review->reply)
                                                <div class="reply-review">
                                                    <div class="review-card ms-3">
                                                        <div class="review-header">
                                                            <div class="user-info">
                                                                <div>
                                                                    <h5>{{ $listing->seller?->username }}</h5>
                                                                    @if ($listing->seller?->portfolio)
                                                                        <div class="level">
                                                                            {{ $listing->seller?->portfolio?->portfolio_name }}
                                                                        </div>
                                                                    @endif
                                                                    <span>{{ $review->reply->created_at->format('M d, Y') }}</span>
                                                                </div>
                                                            </div>
                                                        </div>

                                                        <p class="review-text">
                                                            {{ $review->reply->review }}
                                                        </p>
                                                    </div>
                                                </div>
                                            @elseif(auth()->check() && isset($user) && $review->seller_id == $user->id)
                                                <div class="reply-section text-end mt-3">
                                                    <div class="button-wrap">
                                                        <button type="button"
                                                            class="reply-btn">{{ __('Reply') }}</button>
                                                    </div>
                                                    <div class="form-box" style="display: none;">
                                                        <form action="{{ route('listing.seller.reply') }}"
                                                            method="POST">
                                                            @csrf
                                                            <input name="reply_to" type="hidden"
                                                                value="{{ encrypt($review->id) }}">
                                                            <div class="td-form-group">
                                                                <div class="input-field">
                                                                    <textarea name="review" rows="4" placeholder="{{ __('Write your reply...') }}" required></textarea>
                                                                </div>
                                                                <p class="feedback-invalid d-none">
                                                                    {{ __('This field is required') }}</p>
                                                            </div>
                                                            <div
                                                                class="btn-inner justify-content-end d-flex align-items-center gap-2 flex-wrap mt-12">
                                                                <button type="submit" class="primary-button btn-sm">
                                                                    <span class="btn-text">{{ __('Send') }}</span>
                                                                </button>
                                                            </div>
                                                        </form>
                                                    </div>
                                                </div>
                                            @endif
                                        </div>
                                    </div>
                                @empty
                                    <div class="col-12">
                                        <div class="text-center">
                                            <i class="fa-regular fa-star fa-3x text-muted mb-3"></i>
                                            <h5 class="text-muted">{{ __('No reviews yet') }}</h5>
                                            <p class="text-muted">{{ __('Be the first to review this product!') }}</p>
                                        </div>
                                    </div>
                                @endforelse
                            </div>

                            @if ($listing->total_reviews > 5)
                                <div class="text-center mt-4">
                                    <button type="button" class="primary-button btn-outline" id="loadMoreReviews"
                                        data-listing-id="{{ $listing->id }}" data-offset="5">
                                        {{ __('Load More Reviews') }}
                                    </button>
                                </div>
                            @endif
                        </div>
                    </div>
                </div>

                <div class="col-xxl-4 col-xl-4 col-lg-4">
                    <div class="items-sidebar">
                        <div class="row gy-30">
                            <div class="col-xl-12">
                                <div class="seller-info-card">
                                    @if (setting('flash_sale_status', 'flash_sale') == '1' &&
                                            $listing->is_flash &&
                                            now()->parse(setting('flash_sale_start_date', 'flash_sale'))->lte(now()) &&
                                            now()->parse(setting('flash_sale_end_date', 'flash_sale'))->gte(now()))
                                        @php
                                            // Seconds remaining until flash sale ends
                                            $diffInSeconds =
                                                now()
                                                    ->parse(setting('flash_sale_end_date', 'flash_sale'))
                                                    ->diffInSeconds() * -1;
                                            $days = floor($diffInSeconds / (3600 * 24));
                                            $hours = floor(($diffInSeconds % (3600 * 24)) / 3600);
                                            $minutes = floor(($diffInSeconds % 3600) / 60);
                                            $seconds = $diffInSeconds % 60;
                                        @endphp

                                        <div class="flash-sale-countdown mb-3"
                                            data-background="{{ themeAsset('images/flash-sale/flash-bg-02.png') }}">
                                            <div class="offer-icon">
                                                <svg width="20" height="20" viewBox="0 0 20 20" fill="none"
                                                    xmlns="http://www.w3.org/2000/svg">
                                                    <g clip-path="url(#clip0_2385_606)">
                                                        <path
                                                            d="M10 20C15.5214 20 20 15.5214 20 10C20 4.47856 15.5214 0 10 0C4.47856 0 0 4.47856 0 10C0 15.5214 4.47856 20 10 20ZM9.28569 4.28572C9.28569 3.89285 9.60713 3.57142 10 3.57142C10.3929 3.57142 10.7143 3.89285 10.7143 4.28572V9.65715L14.0179 12.3C14.325 12.5464 14.375 12.9964 14.1286 13.3036C13.9893 13.4786 13.7822 13.5714 13.5714 13.5714C13.4143 13.5714 13.2571 13.5214 13.125 13.4143L9.55359 10.5572C9.38574 10.4214 9.28575 10.2179 9.28575 10V4.28572H9.28569Z"
                                                            fill="white"></path>
                                                    </g>
                                                    <defs>
                                                        <clipPath id="clip0_2385_606">
                                                            <rect width="20" height="20" fill="white"></rect>
                                                        </clipPath>
                                                    </defs>
                                                </svg>
                                            </div>
                                            <div class="flash-countdown">
                                                <div class="time-block">
                                                    <span class="time-number" id="days">{{ $days }}</span>
                                                    <span class="time-label">{{ __('Days') }}</span>
                                                </div>
                                                <div class="time-block">
                                                    <span class="time-number" id="hours">{{ $hours }}</span>
                                                    <span class="time-label">{{ __('Hours') }}</span>
                                                </div>
                                                <div class="time-block">
                                                    <span class="time-number" id="minutes">{{ $minutes }}</span>
                                                    <span class="time-label">{{ __('Mins') }}</span>
                                                </div>
                                                <div class="time-block">
                                                    <span class="time-number" id="seconds">{{ $seconds }}</span>
                                                    <span class="time-label">{{ __('Secs') }}</span>
                                                </div>
                                            </div>
                                        </div>
                                    @endif
                                    <div class="seller-info-top">
                                        <div class="seller-info">
                                            <div class="avatar">
                                                <img src="{{ $listing->seller->avatar_path }}"
                                                    alt="{{ $listing->seller->full_name }}">
                                            </div>
                                            <div class="seller-details">
                                                <h3><a
                                                        href="{{ route('seller.details', $listing->seller->username) }}">{{ $listing->seller->username }}</a>
                                                </h3>
                                                @if ($listing->seller?->portfolio)
                                                    <div class="level">
                                                        {{ $listing->seller?->portfolio?->portfolio_name }}
                                                    </div>
                                                @endif
                                                <div class="items-sold">{{ __('Items Sold') }}:
                                                    {{ $listing->seller->total_sold }}</div>
                                            </div>
                                        </div>
                                        @auth
                                            @if ($listing?->seller?->accept_profile_chat)
                                                <a href="{{ buyerSellerRoute('chat.index', $listing->seller->username) }}"
                                                    class="chatting-btn">
                                                    <span class="icon"><i class="fi fi-rr-comments"></i></span>
                                                    <span class="text">{{ __('Chat') }}</span>
                                                </a>
                                            @endif
                                        @endauth
                                    </div>
                                    <div class="inner-contents">
                                        @if ($listing->seller?->coupons()?->exists())
                                            <div class="coupon-info">
                                                {{ __('Do you have a coupon code?') }} <a href="javascript:void(0)"
                                                    class="apply-link apply-coupon">{{ __('Apply It') }}</a>
                                            </div>
                                        @endif





                                        <form action="{{ route('buy-now') }}" method="post" id="buyNowForm">
                                            @csrf
                                            <input type="hidden" name="product_id" value="{{ $listing->id }}">
                                            @if ($listing->seller?->coupons()?->exists())
                                                <div class="coupon-input mt-3" style="display: none;">
                                                    <input type="text" name="coupon" value="{{ old('coupon') }}"
                                                        class="form-control"
                                                        placeholder="{{ __('Insert Voucher Code') }}">
                                                </div>
                                            @endif

                                            <h6 class="availability text-center">
                                                {{ $listing->quantity }} {{ __('Available') }}
                                            </h6>

                                            <div class="quantity-control">
                                                <button type="button" class="qty-btn" id="decrease-btn">−</button>
                                                <input min="1" type="text" id="quantity-input" name="quantity"
                                                    value="1" max="{{ $listing->quantity }}" class="quantity">
                                                <button type="button" class="qty-btn" id="increase-btn">+</button>
                                            </div>

                                            <div class="mt-2 text-center">
                                                <span class="error-msg text-danger d-none"
                                                    id="invalid-error">{{ __('Please enter a valid positive number.') }}</span>
                                            </div>

                                            <div class="total-info">
                                                <h5 class="total-label">{{ __('Total Price') }}</h5>
                                                <span class="total-price"><span>{{ $currencySymbol }}</span><span
                                                        id="total-price">{{ $listing->final_price }}</span></span>
                                            </div>

                                            <button type="submit"
                                                class="primary-button btn-md w-100 {{ $listing->is_out_of_stock ? 'disabled' : '' }}"
                                                @disabled($listing->is_out_of_stock)>
                                                <span>{{ $listing->is_out_of_stock ? __('Out of Stock') : __('Buy Now') }}</span>
                                            </button>
                                        </form>
                                    </div>
                                </div>
                            </div>

                            @if ($otherSellerListings->count())
                                <div class="col-xl-12">
                                    <div class="items-details-sidebar">
                                        <div class="suggested-section">
                                            <h3>{{ __('Suggested Items') }}</h3>
                                            @foreach ($otherSellerListings as $item)
                                                <a href="{{ route('listing.details', $item->slug) }}"
                                                    class="suggested-item">
                                                    <div class="suggested-img">
                                                        <img src="{{ asset($item->thumbnail) }}"
                                                            alt="{{ $item->product_name }}">
                                                    </div>
                                                    <div class="suggested-info">
                                                        <h4>{{ Str::limit($item->product_name, 20) }}</h4>
                                                        <div class="offer-count">
                                                            {{ amountWithCurrency($item->final_price) }}</div>
                                                    </div>
                                                </a>
                                            @endforeach
                                        </div>
                                    </div>
                                </div>
                            @endif
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
    <!-- items details section end -->

    <!-- Best selling product start -->
    @if ($suggested->count())
        <section class="best-selling-product gray-bg section_space-py">
            <div class="container">
                <div class="section-header section-header-3 title_mb">
                    <h2 class="section-title">{{ __('Suggested Items') }}</h2>
                    <div class="view-all-button">
                        <a href="{{ route('all.listing') }}" class="view-all-btn">{{ __('View All') }}</a>
                    </div>
                </div>
                <div class="row gy-30">
                    @foreach ($suggested as $item)
                        @include('frontend::listings.include.item-block', ['listing' => $item])
                    @endforeach
                </div>
            </div>
        </section>
    @endif
    <!-- Best selling product end -->

    <!-- flag reason modal -->
    <div class="modal-medium modal fade" id="flgReasonModal" tabindex="-1" aria-labelledby="flgReasonModalLabel"
        aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">
                <div class="modal-header d-flex justify-content-between gap-1">
                    <h4 class="title fw-semibold" id="flgReasonModalLabel">{{ __('Flag Reason') }}</h4>
                    <button type="button" class="btn-close shadow-none" data-bs-dismiss="modal" aria-label="Close">
                    </button>
                </div>
                <div class="modal-body p-4">
                    <form action="{{ route('review.flag') }}" method="POST">
                        @csrf
                        <input type="hidden" name="review_id" id="flag_review_id">

                        <div class="td-form-group">
                            <div class="input-field">
                                <textarea name="flag_reason" rows="4" placeholder="{{ __('Write your reason...') }}" required></textarea>
                            </div>
                            <p class="feedback-invalid d-none">{{ __('This field is required') }}</p>
                        </div>
                        <div class="btn-inner d-flex align-items-center gap-2 flex-wrap mt-25">
                            <button type="submit" class="primary-button btn-sm">
                                <span class="btn-text">{{ __('Send Report') }}</span>
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
@endsection

@push('js')
    <script>
        'use strict';
        var __quantity = {{ $listing->quantity }};
        var unitPrice = {{ $listing->final_price }};


        // pricing calculation
        $(document).ready(function() {
            toggleUnitPrice(1);

            $("#increase-btn").click(function() {
                updateQuantity(1);
            });

            $("#decrease-btn").click(function() {
                updateQuantity(-1);
            });

            $("#quantity-input").on("input", function() {
                validateAndCalculate();
            });

            function updateQuantity(change) {
                let currentQuantity = parseInt($("#quantity-input").val().trim()) || 1;
                let newQuantity = currentQuantity + change;
                if (newQuantity > __quantity) {
                    showNotification(
                        "error",
                        `Please enter a valid number less than ${__quantity}`
                    );
                    $("#quantity-input").val(__quantity).change();
                    return;
                }
                if (newQuantity < 1) {
                    showError("#invalid-error");
                    $("#quantity-input").val("1");
                    return;
                }


                hideError();
                $("#quantity-input").val(newQuantity);

                updateTotalPrice(newQuantity);
                toggleUnitPrice(newQuantity);
            }

            function validateAndCalculate() {
                const value = $("#quantity-input").val().trim();

                if (!/^\d+$/.test(value) || parseInt(value) < 1) {
                    showError("#invalid-error");
                } else {
                    hideError();
                    updateTotalPrice(parseInt(value));
                    toggleUnitPrice(parseInt(value));
                }
            }

            function updateTotalPrice(quantity) {
                const totalPrice = (quantity * unitPrice).toFixed(2);
                $("#total-price").text(totalPrice);
            }

            function toggleUnitPrice(quantity) {
                $(".unit-price").toggleClass("d-none", quantity === 1);
            }

            function showError(selector) {
                $(".text-danger").addClass("d-none");
                $(selector).removeClass("d-none");
            }

            function hideError() {
                $(".text-danger").addClass("d-none");
            }
        });

        $(document).ready(function() {
            // Initialize Swiper
            var itemSmallNav = new Swiper('.item-small-nav', {
                spaceBetween: 10,
                slidesPerView: 4,
                freeMode: true,
                watchSlidesProgress: true,
            });

            var itemDetailsActive = new Swiper('.item-details-active', {
                spaceBetween: 10,
                thumbs: {
                    swiper: itemSmallNav,
                },
            });

            // Share button
            $(document).on('click', '.share-btn', function() {
                window.navigator.share({
                    title: '{{ $listing->product_name }}',
                    url: window.location.href,
                });
            });

            // Wishlist
            $(document).on('click', '.wish', function(event) {
                event.preventDefault();
                $.ajax({
                    url: "{{ route('addToWishlist') }}",
                    type: 'GET',
                    data: {
                        wishlist: {{ $listing->id }}
                    },
                    success: function(response) {
                        if (response.success) {
                            if (response.action == 'added') {
                                showNotification('success', 'Added to wishlist!');
                                $('.wishlist-text').text('{{ __('Wishlisted') }}');
                                $('.wish').addClass('active');
                            } else {
                                showNotification('success', 'Removed from wishlist!');
                                $('.wish').removeClass('active');
                                $('.wishlist-text').text('{{ __('Wishlist') }}');
                            }
                        }
                    },
                    error: () => showNotification('error', 'Something went wrong!')
                });
            });

            // Follow seller
            $(document).on('click', '.follow-btn', function(event) {
                event.preventDefault();
                $.ajax({
                    url: "{{ route('follow.seller', $listing->seller->username) }}",
                    type: 'POST',
                    data: {
                        '_token': "{{ csrf_token() }}"
                    },
                    success: function(response) {
                        if (response.success) {
                            if (response.action == 'added') {
                                showNotification('success',
                                    '{{ __('Now you are following this seller') }}');
                                $('.follow-btn').text('{{ __('Unfollow') }}');
                            } else {
                                showNotification('success',
                                    '{{ __('Now you are not following this seller') }}');
                                $('.follow-btn').text('{{ __('Follow') }}');
                            }
                        } else {
                            showNotification('error', response.message ??
                                'Something went wrong!');
                        }
                    },
                    error: () => showNotification('error', 'Something went wrong!')
                });
            });

            // Apply coupon toggle
            $(document).on('click', '.apply-coupon, .apply-link', function() {
                $('.coupon-input').slideToggle();
            });

            // Reply button toggle
            $(document).on('click', '.reply-btn', function() {
                $(this).closest('.reply-section').find('.form-box').first().slideToggle();
            });

            // Report button
            $(document).on('click', '.report-btn', function() {
                var reviewId = $(this).data('id');
                $('#flag_review_id').val(reviewId);
            });
        });
    </script>
@endpush
