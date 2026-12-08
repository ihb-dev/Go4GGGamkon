@extends('frontend::layouts.app', ['bodyClass' => 'home-2'])

@section('title')
    {{ __('Checkout') }}
@endsection
@section('content')
    <section class="checkout-section section_space-py">
        <div class="container">
            <div class="checkout-area-content">
                <div class="checkout-box">
                    <form action="{{ route('payment') }}" method="post" enctype="multipart/form-data">
                        @csrf
                        <div class="row gy-50">
                            <div class="col-lg-6">
                                <div class="checkout-left my-4">
                                    <div class="payment-method-box">
                                        <div class="header-box">
                                            <h4>{{ __('Fill Custom Field for seller') }}</h4>
                                        </div>
                                        <div class="inner">
                                            @if (isset($listing) && $listing->custom_fields)
                                                @include('frontend::checkout.seller-custom-field', [
                                                    'listing' => $listing,
                                                ])
                                            @endif
                                        </div>
                                    </div>
                                </div>

                                <div class="checkout-left">
                                    <div class="payment-method-box">
                                        <div class="header-box">
                                            <h4>{{ __('Select Your Payment Method') }}</h4>
                                        </div>
                                        <div class="inner">
                                            <!-- Include dynamic payment gateways -->
                                            @include('frontend::checkout.gateway', [
                                                'product_order' => !isset($checkout['plan_data']),
                                                'is_plan' => isset($checkout['plan_data']),
                                            ])
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="col-lg-6">
                                <div class="checkout-right">
                                    <div class="checkout-card-box">
                                        <div class="header-title">
                                            <h4>{{ __('Your Order') }}</h4>
                                        </div>
                                        <div class="full-box">
                                            <div class="checkout-card">
                                                <div class="img-box">
                                                    @if (isset($listing))
                                                        <div class="img">
                                                            <img src="{{ $listing->thumbnail_url }}" alt="GAME ICON">
                                                        </div>
                                                    @else
                                                        <div class="img">
                                                            <img src="{{ asset($checkout['plan_data']->image) }}"
                                                                alt="GAME ICON">
                                                        </div>
                                                    @endif
                                                </div>
                                                <div class="text">
                                                    @if (isset($listing))
                                                        <div class="top">
                                                            <h6 class="title">{{ $listing->product_name }}</h6>
                                                            <p class="price">
                                                                {{ setting('currency_symbol', 'global') }}{{ $listing->price }}
                                                            </p>
                                                        </div>
                                                        <span class="category">{{ __('Games') }}</span>
                                                    @else
                                                        <div class="top">
                                                            <h6 class="title">{{ $checkout['plan_data']->name }}</h6>
                                                            <p class="price">
                                                                {{ setting('currency_symbol', 'global') }}{{ number_format($checkout['total'], 2) }}
                                                            </p>
                                                        </div>
                                                        <span class="category">{{ __('Plan') }}</span>
                                                    @endif
                                                </div>
                                            </div>
                                            <div class="checkout-payment">
                                                @if (isset($listing))
                                                    <div class="subtotal payment-point">
                                                        <div class="left">
                                                            <p>{{ __('Quantity') }}</p>
                                                        </div>
                                                        <div class="right">
                                                            <p>{{ $checkout['quantity'] . ' ' . __('Item') }}
                                                            </p>
                                                        </div>
                                                    </div>
                                                @endif

                                                @if (isset($listing) && $listing->price != $listing->final_price)
                                                    <div class="voucher payment-point">
                                                        <div class="left">
                                                            <p>{{ __('Discount') }}
                                                                ({{ $listing->discount_type == 'percentage' ? $listing->discount_value . '%' : setting('currency_symbol', 'global') . $listing->discount_value }})
                                                            </p>
                                                        </div>
                                                        <div class="right">
                                                            <p>- {{ setting('currency_symbol', 'global') }}{{ number_format($listing->discount_amount, 2) }}
                                                            </p>
                                                        </div>
                                                    </div>
                                                @endif
                                                <div class="subtotal payment-point">
                                                    <div class="left">
                                                        <p>{{ __('Subtotal') }}</p>
                                                    </div>
                                                    <div class="right">
                                                        <p>{{ setting('currency_symbol', 'global') }}{{ number_format($checkout['subtotal'], 2) }}
                                                        </p>
                                                    </div>
                                                </div>
                                                @if (isset($checkout['coupon']))
                                                    <div class="voucher payment-point">
                                                        <div class="left">
                                                            <p>{{ __('Coupon Discount') }}</p>
                                                        </div>
                                                        <div class="right">
                                                            <p>- {{ setting('currency_symbol', 'global') }}{{ number_format($checkout['coupon_discount_amount'], 2) }}
                                                            </p>
                                                        </div>
                                                    </div>
                                                @endif

                                                <hr class="payment-line" />
                                                <div class="total payment-point payment-point-bold">
                                                    <div class="left">
                                                        <p>{{ __('Charge') }}</p>
                                                    </div>
                                                    <div class="right">
                                                        <p>{{ setting('currency_symbol', 'global') }}<span
                                                                class="charge-amount">0</span></p>
                                                    </div>
                                                </div>
                                                <div class="total payment-point payment-point-bold">
                                                    <div class="left">
                                                        <p>{{ __('TOTAL') }}</p>
                                                    </div>
                                                    <div class="right">
                                                        <p>{{ setting('currency_symbol', 'global') }}<span
                                                                class="total-amount">{{ number_format($checkout['total'], 2) }}</span>
                                                        </p>
                                                    </div>
                                                </div>
                                                <div class="total payment-point payment-point-bold">
                                                    <div class="left">
                                                        <p>{{ __('Payable Amount') }}</p>
                                                    </div>
                                                    <div class="right">
                                                        <p><span
                                                                class="payable-symbol">{{ setting('currency_symbol', 'global') }}</span><span
                                                                class="payable-amount">{{ number_format($checkout['total'], 2) }}</span>
                                                        </p>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="pay-now-btn">
                                                <button type="submit" class="primary-button btn-md w-100">
                                                    <span class="btn-text">{{ __('Pay Now') }}</span>
                                                </button>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </section>
@endsection
@push('js')
    <script src="{{ asset('/global/js/custom.js') }}?v={{ env('APP_VERSION') ?? app()->version() }}"></script>
    <script>
        'use strict';
        $(document).on('change', 'input[name="paymentMethod"]', function() {
            methodChanged();
        });

        // If a user selects Topup/Balance header, make sure gateway header is unselected (and vice versa).
        // Note: the gateway/topup/balance header radios are named "paySource" in the gateway partial.
        $(document).on('change', 'input[name="paySource"]', function() {
            // `gateway.blade.php` will set the corresponding paymentMethod and trigger change.
            // This handler is here mainly to cover any edge cases and keep behaviors centralized.
            var source = $(this).val();
            if (source === 'gateway') {
                $('#paymentMethodTopup, #paymentMethodBalance').prop('checked', false);
            } else if (source === 'topup') {
                $('#paymentGateway, #paymentMethodBalance').prop('checked', false);
            } else if (source === 'balance') {
                $('#paymentGateway, #paymentMethodTopup').prop('checked', false);
            }
        });

        $(document).ready(function() {
            // Initial calculation based on the initially selected paymentMethod
            methodChanged();
        });

        function methodChanged(method = null) {
            if (method == null) {
                method = $('[name="paymentMethod"]:checked').val()
            }
            var route =
                "{!! buyerSellerRoute('deposit.gateway', [
                    'code' => '___code___',
                    'amount' => '__amount__',
                    'fromAccxoneCheckout' => true,
                ]) !!}"
                .replace('___code___', method).replace('__amount__', {{ $checkout['total'] }});
            $.ajax({
                url: route,
                success: function(data) {
                    $('.manual-row').html(data.credentials ?? '');
                    $('.charge-amount').text(data.gatewayPayAmount.charge);
                    $('.total-amount').text(data.gatewayPayAmount.finalAmount.toFixed(2));
                    $('.payable-amount').text(data.gatewayPayAmount.payAmount);
                    $('.payable-symbol').text(data.currency_symbol ?? data.currency);
                },
                complete: function() {
                    imagePreview();

                    $(".manual-row .upload-thumb").each(function() {
                        initUploadThumb($(this));
                    });
                },
                error: function(err, data, aa) {
                    var error = err.responseJSON?.message ?? 'error';
                    showNotification('error', error ??
                        "{{ __('Failed to load gateway data. Please try again.') }}");
                }
            });
        }

        function showCloseButton(event) {
            var button = event.target.parentElement.nextElementSibling; // Get the close button
            button.style.display = 'block'; // Show the close button
        }
    </script>
@endpush
