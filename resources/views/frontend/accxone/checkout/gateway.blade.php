<!-- Payment Gateway Section -->
<div class="method-item" id="method-item-1">
    <div class="method-button {{ $gateways->isNotEmpty() ? 'open' : '' }}">
        <div class="form-check">
            <input class="form-check-input" type="radio" name="paySource" id="paymentGateway" value="gateway"
                {{ $gateways->isNotEmpty() ? 'checked' : '' }} />
            <label class="form-check-label" for="paymentGateway">
                {{ __('Payment Gateway') }}
            </label>
        </div>
    </div>
    <div class="method-content {{ $gateways->isNotEmpty() ? 'open' : '' }}">
        <div class="all-payment-checkbox">
            @foreach ($gateways as $gateway)
                <div class="payment-method-checkbox">
                    <input type="radio" name="paymentMethod" value="{{ $gateway->gateway_code }}"
                        id="paymentMethod{{ $loop->index }}" data-parent="gateway"
                        {{ $loop->first ? 'checked' : '' }} />
                    <label for="paymentMethod{{ $loop->index }}" class="check-box-image"
                        data-label="{{ $gateway->gateway_code }}">
                        <div class="img">
                            <img src="{{ asset($gateway->logo) }}" alt="{{ $gateway->name }}" />
                        </div>
                        <div class="check-box-image-text">
                            <h5>{{ $gateway->name }}</h5>
                        </div>
                    </label>
                </div>
            @endforeach
        </div>
        <div class="form-container">
            <div class="manual-row"></div>
        </div>

    </div>
</div>

<!-- Topup Balance Section -->
@if (!isset($fromTopup) && auth()->user()->topup_balance > $checkout['total'])
    <div class="method-item" id="method-item-2">
        <div class="method-button">
            <div class="form-check">
                <input class="form-check-input" type="radio" name="paySource" id="paymentMethodTopup"
                    value="topup" />
                <label class="form-check-label" for="topupPayment">
                    {{ __('Topup Balance') }}
                    {{ setting('currency_symbol', 'global') }}{{ auth()->user()->topup_balance }}
                </label>
            </div>
        </div>
        <div class="method-content">
            <div class="all-payment-checkbox">
                <div class="payment-method-checkbox">
                    <input type="radio" name="paymentMethod" value="topup" id="topupPayment" data-parent="topup" />
                    <label for="topupPayment" class="check-box-image" data-label="topup">
                        <div class="img">
                            <img src="{{ themeAsset('images/payment/topup.png') }}" alt="PAYMENT CARD" />
                            <i class="fas fa-arrow-to-top"></i>
                        </div>
                    </label>
                </div>
            </div>
        </div>
    </div>
@endif

<!-- Balance Section -->
@if (!isset($fromTopup) && auth()->user()->balance > $checkout['total'])
    <div class="method-item" id="method-item-3">
        <div class="method-button">
            <div class="form-check">
                <input class="form-check-input" type="radio" name="paySource" id="paymentMethodBalance"
                    value="balance" />
                <label class="form-check-label" for="balancePayment">
                    {{ __('Balance') }} {{ setting('currency_symbol', 'global') }}{{ auth()->user()->balance }}
                </label>
            </div>
        </div>
        <div class="method-content">
            <div class="all-payment-checkbox">
                <div class="payment-method-checkbox">
                    <input type="radio" name="paymentMethod" value="balance" id="balancePayment"
                        data-parent="balance" />
                    <label for="balancePayment" class="check-box-image" data-label="balance">
                        <div class="img">
                            <img src="{{ themeAsset('images/payment/balance.png') }}" alt="PAYMENT CARD" />
                            <i class="fas fa-arrow-to-top"></i>
                        </div>
                    </label>
                </div>
            </div>
        </div>
    </div>
@endif

@push('js')
    <script>
        'use strict';
        var payGateway = "{{ $gateways->first()->gateway_code ?? '' }}"

        $(document).ready(function() {
            $(document).on('click', '.method-button', function() {
                $(this).find("input[type='radio'][name='paymentMethod']").prop('checked', true).trigger(
                    'change');
            });

            $(document).on('change', "input[name='paymentMethod']", function() {
                var chosen = $(this).val();
                var parent = $(this).data('parent') || 'gateway';

                if (chosen === 'topup') {
                    $('#paymentMethodTopup').prop('checked', true);
                } else if (chosen === 'balance') {
                    $('#paymentMethodBalance').prop('checked', true);
                } else {
                    $('#paymentGateway').prop('checked', true);
                }

                $('#method-item-1 .method-button, #method-item-1 .method-content').toggleClass('open',
                    parent === 'gateway');
                $('#method-item-2 .method-button, #method-item-2 .method-content').toggleClass('open',
                    parent === 'topup');
                $('#method-item-3 .method-button, #method-item-3 .method-content').toggleClass('open',
                    parent === 'balance');
            });

            $(document).on('change', "input[name='paySource']", function() {
                var source = $(this).val();

                if (source === 'topup') {
                    $('#topupPayment').prop('checked', true).trigger('change');
                } else if (source === 'balance') {
                    $('#balancePayment').prop('checked', true).trigger('change');
                } else {
                    var $firstGateway = $("#method-item-1 input[name='paymentMethod']").first();
                    if ($firstGateway.length) {
                        $firstGateway.prop('checked', true).trigger('change');
                    }
                }
            });

            $("#method-item-1 input[name='paymentMethod']").first().trigger('change');
        });
    </script>
@endpush
