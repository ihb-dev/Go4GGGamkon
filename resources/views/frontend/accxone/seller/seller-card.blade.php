<a href="{{ route('seller.details', $seller->username) }}" class="seller-card-link">
    <div class="seller-card">
        <div class="seller-header">
            <div class="avatar">
                <img loading="lazy" src="{{ $seller->avatar_path }}" alt="{{ $seller->username }}">
            </div>
            @if ($seller->portfolio)
                <div class="level-badge">
                    <span class="text">{{ $seller->portfolio->portfolio_name }}</span>
                    <span class="icon"><i class="fi fi-ss-badge"></i></span>
                </div>
            @endif
        </div>
        <h3 class="seller-name">{{ $seller->username }}</h3>
        <div class="seller-rating">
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
        <div class="info-wrap">
            <div class="row-info">
                <span class="label">{{ __('Items Sold:') }}</span>
                <span class="value">{{ $seller->total_sold ?? 0 }}</span>
            </div>
            @if ($seller->country)
                <div class="row-info">
                    <span class="label">{{ $seller->country }}</span>
                    <img class="flag" src="{{ $seller->flag ? $seller->flag['image'] : '' }}"
                        alt="{{ $seller->country }}">
                </div>
            @endif
        </div>
        <div class="bottom-contents">
            <div class="success-box">
                <h3 class="success-rate">{{ $seller->order_success_rate ?? 0 }}%</h3>
                <p>{{ __('Success Rate') }}</p>
            </div>
            <a href="{{ route('seller.details', $seller->username) }}" class="primary-button border-btn">
                <span class="btn-text">{{ __('View Profile') }}</span>
            </a>
        </div>
        @auth
            @if (!$user->is_seller)
                <a href="#" class="fav-button seller-favorite-btn {{ isFollowing($seller) ? 'active' : '' }}"
                    data-username="{{ $seller->username }}">
                    <iconify-icon icon="grommet-icons:favorite" class="fav-icon"></iconify-icon>
                </a>
            @endif
        @endauth
    </div>
</a>
