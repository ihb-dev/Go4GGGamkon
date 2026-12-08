@extends('frontend::layouts.app', ['bodyClass' => 'home-2'])
@section('title')
    {{ $seller->username . ' - ' . setting('site_title') }}
@endsection
@section('meta_keywords')
    {{ trim(setting('meta_keywords', 'meta')) }}
@endsection
@section('meta_description')
    {{ trim(setting('meta_description', 'meta')) }}
@endsection

@section('content')
    <!-- Sellers details section start -->
    <section class="sellers-details section_space-py">
        <div class="container">
            <div class="row gy-50">
                <div class="col-xxl-4 col-xl-4 col-lg-4">
                    <div class="seller-details-left">
                        <div class="seller-card-full mb-30">
                            <div class="seller-header-center">
                                <div class="avatar">
                                    <img src="{{ $seller->avatar_path }}" alt="{{ $seller->username }}">
                                </div>
                                @if ($seller->portfolio)
                                    <div class="avatar-badge" data-bs-toggle="tooltip" data-bs-placement="top"
                                        title="{{ $seller->portfolio?->portfolio_name }}">
                                        <span class="icon">
                                            <img src="{{ asset($seller->portfolio->icon) }}" alt="">
                                        </span>
                                    </div>
                                @endif
                            </div>
                            <div class="seller-rating-center">
                                <div class="stars small">
                                    @php
                                        $rating = $seller->avg_rating ?? 0;
                                        $fullStars = floor($rating);
                                        $hasHalfStar = $rating - $fullStars >= 0.5;
                                    @endphp
                                    @for ($i = 1; $i <= 5; $i++)
                                        @if ($i <= $fullStars)
                                            <i class="fa-solid fa-star"></i>
                                        @elseif ($hasHalfStar && $i == $fullStars + 1)
                                            <i class="fa-solid fa-star-half-stroke"></i>
                                        @else
                                            <i class="fa-regular fa-star"></i>
                                        @endif
                                    @endfor
                                </div>
                                <span>({{ number_format($rating, 1) }})</span>
                            </div>
                            <h3 class="seller-name-center">{{ $seller->username }}</h3>
                            @if ($seller->portfolio)
                                <div class="text-center">
                                    <div class="level-badge">
                                        <span class="text">{{ $seller->portfolio->portfolio_name }}</span>
                                        <span class="icon"><i class="fi fi-ss-badge"></i></span>
                                    </div>
                                </div>
                            @endif
                            @if ($seller->show_following_follower_list)
                                <div class="stats-grid mt-30">
                                    <div class="stat-box">
                                        <h4>{{ $seller->followers()->count() }}</h4>
                                        <p>{{ __('Followers') }}</p>
                                    </div>
                                    <div class="stat-box">
                                        <h4 class="count">{{ $seller->following()->count() }}</h4>
                                        <p class="following">{{ __('Following') }}</p>
                                    </div>
                                </div>
                            @endif
                            <div class="info-grid">
                                <div class="info-item">
                                    <span class="label">{{ __('Items Sold:') }}</span>
                                    <span class="value">{{ $seller->total_sold ?? 0 . ' ' . __('items') }}</span>
                                </div>
                                @if ($seller->country)
                                    <div class="info-item">
                                        <span class="label">{{ $seller->country }}</span>
                                        @if ($seller->flag)
                                            <img class="flag" src="{{ $seller->flag['image'] }}"
                                                alt="{{ $seller->country }}">
                                        @endif
                                    </div>
                                @endif
                            </div>
                            <div class="bottom-wrap">
                                <div class="success-box">
                                    <h3 class="success-rate">{{ $seller->order_success_rate ?? 0 }}%</h3>
                                    <p>{{ __('Success Rate') }}</p>
                                </div>
                                @if (auth()->check() && auth()?->id() != $seller->id && $seller->accept_profile_chat)
                                    <a href="{{ buyerSellerRoute('chat.index', $seller->username) }}" class="btn-chat">
                                        <span class="icon"><i class="fi fi-rr-comments"></i></span>
                                        <span class="text">{{ __('Chat') }}</span>
                                    </a>
                                @endif
                            </div>
                            @if (auth()->check() && auth()?->id() != $seller->id && !$user->is_seller)
                                <div class="text-center mt-3">
                                    <a href="javascript:void(0)"
                                        class="primary-button {{ !isFollowing($seller) ?? 'border-btn' }} follow-btn">
                                        <span
                                            class="btn-text">{{ isFollowing($seller) ? __('Unfollow') : __('Follow') }}</span>
                                    </a>
                                </div>
                            @endif
                        </div>
                        <div class="seller-desc-block">
                            @if ($seller->about)
                                <div class="description-block">
                                    <h4>{{ __('Description') }}</h4>
                                    <p>{{ $seller->about }}</p>
                                </div>
                            @endif
                            @if ($seller->languages && count($seller->languages) > 0)
                                <div class="language-block">
                                    <h4>{{ __('Language') }}</h4>
                                    <div class="lang-items">
                                        @foreach ($seller->languages as $language)
                                            <div class="lang-tag"><strong>{{ $language }}</strong></div>
                                        @endforeach
                                    </div>
                                </div>
                            @endif
                        </div>
                    </div>
                </div>
                <div class="col-xxl-8 col-xl-8 col-lg-8">
                    <div class="seller-details-box">
                        <div class="seller-details-top">
                            <ul class="seller-details-nav" id="sellerTab" role="tablist">
                                <li class="active" role="presentation">
                                    <a class="link" id="items-tab" data-bs-toggle="tab" data-bs-target="#items-content"
                                        type="button" role="tab" aria-controls="items-content"
                                        aria-selected="true">{{ __('All Items') }}</a>
                                </li>
                                <li role="presentation">
                                    <a class="link" id="reviews-tab" data-bs-toggle="tab"
                                        data-bs-target="#reviews-content" type="button" role="tab"
                                        aria-controls="reviews-content" aria-selected="false">{{ __('Reviews') }}</a>
                                </li>
                                @if ($seller->show_following_follower_list)
                                    <li role="presentation">
                                        <a class="link" id="followers-tab" data-bs-toggle="tab"
                                            data-bs-target="#followers-content" type="button" role="tab"
                                            aria-controls="followers-content"
                                            aria-selected="false">{{ __('Followers') }}</a>
                                    </li>
                                    <li role="presentation">
                                        <a class="link" id="following-tab" data-bs-toggle="tab"
                                            data-bs-target="#following-content" type="button" role="tab"
                                            aria-controls="following-content"
                                            aria-selected="false">{{ __('Following') }}</a>
                                    </li>
                                @endif
                            </ul>
                        </div>
                        <div class="tab-content" id="sellerTabContent">
                            {{-- Items Tab --}}
                            <div class="tab-pane fade show active" id="items-content" role="tabpanel"
                                aria-labelledby="items-tab">
                                <div class="seller-items">
                                    <div class="row gy-30">
                                        @forelse ($listings as $listing)
                                            @include('frontend::listings.include.item-block', [
                                                'listing' => $listing,
                                                'listingClass' => 'col-xxl-4 col-xl-4 col-lg-4 col-md-6 col-sm-6'
                                            ])
                                        @empty
                                            <x-luminous.no-data-found has-bg="true" type="{{ __('Items') }}"
                                                class="mt-5" />
                                        @endforelse
                                    </div>
                                    @if ($listings->hasPages())
                                        <div class="d-flex justify-content-center mt-30">
                                            {{ $listings->links('frontend::pagination.pagination') }}
                                        </div>
                                    @endif
                                </div>
                            </div>

                            {{-- Reviews Tab --}}
                            <div class="tab-pane fade" id="reviews-content" role="tabpanel"
                                aria-labelledby="reviews-tab">
                                <div class="seller-details-reviews">
                                    @php
                                        $reviews = $seller->sellerReviews()->with('buyer')->latest()->paginate(10);
                                        $ratingBreakdown = [];
                                        for ($i = 5; $i >= 1; $i--) {
                                            $ratingBreakdown[$i] = $seller
                                                ->sellerReviews()
                                                ->where('rating', $i)
                                                ->count();
                                        }
                                        $totalReviews = $seller->total_reviews ?? 0;
                                    @endphp
                                    <!-- Review summary -->
                                    <div class="reviews-summary">
                                        <div class="rating-box">
                                            <h2>{{ number_format($seller->avg_rating ?? 0, 1) }}</h2>
                                            <div class="stars">
                                                @for ($i = 1; $i <= 5; $i++)
                                                    @if ($i <= floor($seller->avg_rating ?? 0))
                                                        <i class="fa-solid fa-star"></i>
                                                    @else
                                                        <i class="fa-regular fa-star"></i>
                                                    @endif
                                                @endfor
                                            </div>
                                            <p class="review-count">{{ $totalReviews }} {{ __('reviews') }}</p>
                                        </div>
                                        <div class="rating-breakdown">
                                            <h4 class="title">{{ __('Rating Breakdown') }}</h4>
                                            @for ($i = 5; $i >= 1; $i--)
                                                <div class="rating-row">
                                                    <span>{{ $i }}</span>
                                                    <div class="bar">
                                                        <div
                                                            style="width: {{ $totalReviews > 0 ? ($ratingBreakdown[$i] / $totalReviews) * 100 : 0 }}%;">
                                                        </div>
                                                    </div>
                                                </div>
                                            @endfor
                                        </div>
                                    </div>
                                    <!-- Review items -->
                                    <div class="row gy-3">
                                        @forelse ($reviews as $review)
                                            <div class="col-xxl-12">
                                                <div class="review-card">
                                                    <div class="review-header">
                                                        <div class="user-info">
                                                            <img src="{{ $review->buyer->avatar_path ?? '' }}"
                                                                alt="{{ $review->buyer->username ?? '' }}">
                                                            <div>
                                                                <h5>{{ $review->buyer?->username ?? __('Anonymous') }}
                                                                </h5>
                                                                <span>{{ now()->parse($review->created_at)->format('M d, Y') }}</span>
                                                            </div>
                                                        </div>
                                                        <div class="right-info">
                                                            <div class="stars small">
                                                                @for ($i = 1; $i <= 5; $i++)
                                                                    @if ($i <= $review->rating)
                                                                        <i class="fa-solid fa-star"></i>
                                                                    @else
                                                                        <i class="fa-regular fa-star"></i>
                                                                    @endif
                                                                @endfor
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <p class="review-text">{{ $review->review }}</p>
                                                </div>
                                            </div>
                                        @empty
                                            <x-luminous.no-data-found has-bg="true" type="{{ __('Reviews') }}" />
                                        @endforelse
                                    </div>
                                    @if ($reviews->hasPages())
                                        <div class="d-flex justify-content-center mt-30">
                                            {{ $reviews->links('frontend::pagination.pagination') }}
                                        </div>
                                    @endif
                                </div>
                            </div>

                            @if ($seller->show_following_follower_list)
                                {{-- Followers Tab --}}
                                <div class="tab-pane fade" id="followers-content" role="tabpanel"
                                    aria-labelledby="followers-tab">
                                    <div class="seller-details-reviews">
                                        <div class="row gy-3">
                                            @php
                                                $followers_list = $seller
                                                    ->followers()
                                                    ->paginate(perPage: 10, pageName: 'followers');
                                            @endphp
                                            @forelse ($followers_list as $follower)
                                                <div class="col-xxl-12">
                                                    <div class="followers-card">
                                                        <div class="followers-info">
                                                            <div class="avater">
                                                                <img src="{{ $follower->avatar_path }}"
                                                                    alt="{{ $follower->username }}">
                                                            </div>
                                                            <div class="right-info">
                                                                <h5 class="name">{{ $follower->username }}</h5>
                                                                @if ($follower->is_seller)
                                                                    <div class="stars x-small">
                                                                        @php
                                                                            $fRating = $follower->avg_rating ?? 0;
                                                                        @endphp
                                                                        @for ($i = 1; $i <= 5; $i++)
                                                                            @if ($i <= floor($fRating))
                                                                                <i class="fa-solid fa-star"></i>
                                                                            @else
                                                                                <i class="fa-regular fa-star"></i>
                                                                            @endif
                                                                        @endfor
                                                                    </div>
                                                                    <span
                                                                        class="items-sold">{{ $follower->total_sold ?? 0 }}
                                                                        {{ __('Items Sold') }}</span>
                                                                @else
                                                                    <span
                                                                        class="items-sold">{{ $follower->total_purchased ?? 0 }}
                                                                        {{ __('Items Purchased') }}</span>
                                                                @endif
                                                            </div>
                                                        </div>
                                                        <div class="followers-contents">
                                                            <p class="followers-text">
                                                                {{ __('Member Since:') }}
                                                                {{ now()->parse($follower->created_at)->format('F Y') }}
                                                            </p>
                                                        </div>
                                                    </div>
                                                </div>
                                            @empty
                                                <x-luminous.no-data-found has-bg="true" type="{{ __('Followers') }}" />
                                            @endforelse
                                        </div>
                                        @if ($followers_list->hasPages())
                                            <div class="d-flex justify-content-center mt-30">
                                                {{ $followers_list->links('frontend::pagination.pagination') }}
                                            </div>
                                        @endif
                                    </div>
                                </div>

                                {{-- Following Tab --}}
                                <div class="tab-pane fade" id="following-content" role="tabpanel"
                                    aria-labelledby="following-tab">
                                    <div class="seller-details-reviews">
                                        <div class="row gy-3">
                                            @php
                                                $following_list = $seller
                                                    ->following()
                                                    ->paginate(perPage: 10, pageName: 'following');
                                            @endphp
                                            @forelse ($following_list as $following)
                                                <div class="col-xxl-12">
                                                    <div class="followers-card">
                                                        <div class="followers-info">
                                                            <div class="avater">
                                                                <img src="{{ $following->avatar_path }}"
                                                                    alt="{{ $following->username }}">
                                                            </div>
                                                            <div class="right-info">
                                                                <h5 class="name">{{ $following->username }}</h5>
                                                                @if ($following->is_seller)
                                                                    <div class="stars x-small">
                                                                        @php
                                                                            $fRating = $following->avg_rating ?? 0;
                                                                        @endphp
                                                                        @for ($i = 1; $i <= 5; $i++)
                                                                            @if ($i <= floor($fRating))
                                                                                <i class="fa-solid fa-star"></i>
                                                                            @else
                                                                                <i class="fa-regular fa-star"></i>
                                                                            @endif
                                                                        @endfor
                                                                    </div>
                                                                    <span
                                                                        class="items-sold">{{ $following->total_sold ?? 0 }}
                                                                        {{ __('Items Sold') }}</span>
                                                                @else
                                                                    <span
                                                                        class="items-sold">{{ $following->total_purchased ?? 0 }}
                                                                        {{ __('Items Purchased') }}</span>
                                                                @endif
                                                            </div>
                                                        </div>
                                                        <div class="followers-contents">
                                                            <p class="followers-text">
                                                                {{ __('Member Since:') }}
                                                                {{ $following->created_at->format('F Y') }}
                                                            </p>
                                                        </div>
                                                    </div>
                                                </div>
                                            @empty
                                                <x-luminous.no-data-found has-bg="true" type="{{ __('Followings') }}" />
                                            @endforelse
                                        </div>
                                        @if ($following_list->hasPages())
                                            <div class="d-flex justify-content-center mt-30">
                                                {{ $following_list->links('frontend::pagination.pagination') }}
                                            </div>
                                        @endif
                                    </div>
                                </div>
                            @endif
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
    <!-- Sellers details section end -->
@endsection
@push('js')
    <script>
        'use strict';
        // Follow button functionality
        $(document).on('click', '.follow-btn', function(event) {
            event.preventDefault();

            $.ajax({
                url: "{{ route('follow.seller', $seller->username) }}",
                type: 'POST',
                data: {
                    '_token': "{{ csrf_token() }}"
                },
                success: function(response) {
                    if (response.success) {
                        if (response.action == 'added') {
                            showNotification('success',
                                '{{ __('Now you are following this seller') }}');
                            $('.follow-btn .btn-text').text('{{ __('Unfollow') }}');
                            $('.follow-btn').removeClass('border-btn');
                        } else {
                            showNotification('error',
                                '{{ __('Now you are not following this seller') }}');
                            $('.follow-btn .btn-text').text('{{ __('Follow') }}');
                            $('.follow-btn').addClass('border-btn');
                        }
                    } else {
                        showNotification('error', response.message ?? 'Something went wrong!');
                    }
                },
                error: (error) => {
                    showNotification('error', 'Something went wrong!');
                }
            });
        });

        // Tab switching with active class handling
        $(document).on('click', '.seller-details-nav li a', function(e) {
            e.preventDefault();
            $('.seller-details-nav li').removeClass('active');
            $(this).closest('li').addClass('active');

            var target = $(this).attr('data-bs-target');
            $('.tab-content .tab-pane').removeClass('show active');
            $(target).addClass('show active');
        });
    </script>
@endpush
