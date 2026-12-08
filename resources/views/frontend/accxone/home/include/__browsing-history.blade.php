@php
    $history = json_decode(request()->cookie('browsing_history', '[]')) ?? [];
@endphp
@if ($history && count($history) > 0)
    <!-- Browsing history start -->
    <section class="browsing-history section_space-pT">
        <div class="container">
            <div class="section-header section-header-2 title_mb">
                <h2 class="section-title">{{ $data['title'] }}</h2>
                @if ($history)
                    <div class="view-all-button">
                        <a href="javascript:void(0)"
                            class="view-all-btn browsing-history-remove-all">{{ __('Remove all') }}</a>
                    </div>
                @endif
            </div>
            <div class="all-browsing-history">
                <div class="swiper myBrowsingHistorySwiper">
                    <div class="swiper-wrapper">
                        @foreach (App\Models\Listing::find($history) ?? [] as $listing)
                            <div class="swiper-slide">
                                <div class="browsing-history-card">
                                    <a href="{{ $listing->url }}">
                                        <div class="games-details">
                                            <div class="image-title">
                                                <div class="image">
                                                    <img src="{{ asset($listing->thumbnail_url) }}" alt="">
                                                </div>
                                                <div class="title">
                                                    <h6>{{ $listing->product_name }}</h6>
                                                    <p>{{ $listing->quantity }} {{ __('Offers') }}</p>
                                                </div>
                                            </div>
                                        </div>
                                    </a>
                                    <a href="{{ route('seller.details', $listing?->seller?->username) }}">
                                        <div class="user-details">
                                            <div class="left-side">
                                                <div class="user-img">
                                                    <img src="{{ $listing->seller?->avatar_path }}" alt="">
                                                </div>
                                                <div class="user-name">
                                                    <h6>{{ $listing?->seller?->username }}</h6>
                                                    @if ($listing->seller?->portfolio?->portfolio_name)
                                                        <p>{{ $listing->seller->portfolio->portfolio_name }}</p>
                                                    @endif
                                                </div>
                                            </div>
                                            <div class="right-side">
                                                <h5>{{ number_format($listing->final_price, 2) }}
                                                    <span>{{ setting('site_currency', 'global') }}</span>
                                                </h5>
                                            </div>

                                        </div>
                                    </a>
                                    <div class="remove-item">
                                        <button class="remove-btn browsing-history" data-id="{{ $listing->enc_id }}">
                                            <img src="{{ themeAsset('images/icon/remove-icon.svg') }}" alt="">
                                        </button>
                                    </div>
                                </div>
                            </div>
                        @endforeach
                    </div>
                    <div class="swiper-pagination"></div>

                    @if ($history)
                        <div class="swiper-arrow-buttons">
                            <button
                                class="swiper-browsingHistory-button-next browsing-history-next browsing-history-swiper-btn">
                                <img src="{{ themeAsset('images/icon/right-arrow-icon.png') }}" alt="">
                            </button>
                            <button
                                class="swiper-browsingHistory-button-prev browsing-history-prev browsing-history-swiper-btn">
                                <img src="{{ themeAsset('images/icon/left-arrow-icon.png') }}" alt="">
                            </button>
                        </div>
                    @else
                        <p class="text-center">{{ __('No browsing history found.') }}</p>
                    @endif
                </div>
            </div>
    </section>
    <!-- Browsing history end -->

    @push('js')
        <script>
            $(document).on('click', '.remove-btn.browsing-history,.browsing-history-remove-all', function(e) {
                var btn = $(this);
                var id = $(this).data('id');
                $.ajax({
                    url: "{{ route('browsing.history.delete') }}",
                    type: "GET",
                    data: {
                        id: id
                    },
                    success: function(response) {
                        btn.closest('.swiper-slide').remove();
                        if (!id) {
                            $('.all-browsing-history .swiper-wrapper').html('');
                            $('.browsing-history-remove-all,.swiper-arrow-buttons').remove();
                            showNotification('success', "{{ __('All browsing history removed.') }}");
                        } else {
                            showNotification('success', "{{ __('Browsing history item removed.') }}");
                        }
                    }
                });
            })
        </script>
    @endpush
@endif
