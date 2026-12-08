@extends('frontend::pages.index', ['mainClass' => 'home-2'])
@section('title')
    {{ $data->title }}
@endsection
@section('meta_keywords')
    {{ $data['meta_keywords'] }}
@endsection
@section('meta_description')
    {{ $data['meta_description'] }}
@endsection
@section('page-content')
    @php
        $plans = \App\Models\SubscriptionPlan::all();
        $isSubscribed = fn($plan) => $user?->is_seller && $user?->hasValidSubscription && $user->hasValidSubscription?->plan_id == $plan->id;
    @endphp

    <!-- Subscription plan section start -->
    <section class="subscription-plan-section section_space-py">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-xxl-10">
                    <div class="row gy-30 {{ $plans->isEmpty() ? 'justify-content-center' : '' }}">
                        @forelse ($plans as $plan)
                            <div class="col-xxl-4 col-xl-4 col-lg-6 col-md-6">
                                <div class="subscription-plan-item {{ $plan->is_featured ? 'is-active' : '' }}">
                                    <div class="plan-top-wrap">
                                        <div class="plan-top-info" data-background="{{ asset($plan->image) }}">
                                            <h3 class="plan-title">{{ $plan->name }}</h3>
                                            <div class="plan-details">
                                                <h4 class="price-value">{{ $currencySymbol }}{{ $plan->price }}</h4>
                                                <sub class="plan-rate">/{{ __(':count days', ['count' => $plan->validity]) }}</sub>
                                            </div>
                                            @if ($plan->is_featured)
                                                <div class="price-badge">
                                                    <span>{{ $plan->badge }}</span>
                                                </div>
                                            @endif
                                        </div>
                                        <div class="plan-actions">
                                            <a href="{{ route('checkout', ['type' => 'plan', 'data' => $plan->id]) }}" 
                                               class="primary-button {{ !$plan->is_featured && !$isSubscribed($plan) ? 'border-btn' : '' }} btn-sm w-100">
                                                <span class="btn-text">{{ $isSubscribed($plan) ? __('Subscribed') : __('Subscribe') }}</span>
                                            </a>
                                        </div>
                                    </div>
                                    <div class="price-list">
                                        <ul>
                                            <li>
                                                <div class="icon-list">
                                                    <span class="icon"><i class="fi fi-rr-check"></i></span>
                                                    <p class="text">{{ __('Listing Limit:') }} {{ $plan->listing_limit }} {{ __('items') }}</p>
                                                </div>
                                            </li>
                                            <li>
                                                <div class="icon-list">
                                                    <span class="icon"><i class="fi fi-rr-check"></i></span>
                                                    <p class="text">{{ __('Price:') }} {{ $currencySymbol . $plan->price }}</p>
                                                </div>
                                            </li>
                                            <li>
                                                <div class="icon-list">
                                                    <span class="icon"><i class="fi fi-rr-check"></i></span>
                                                    <p class="text">{{ __('Validity:') }} {{ $plan->validity }} {{ __('Days') }}</p>
                                                </div>
                                            </li>
                                            <li>
                                                <div class="icon-list">
                                                    <span class="icon"><i class="fi fi-rr-check"></i></span>
                                                    <p class="text">{{ __('Flash Sale Limit:') }} {{ $plan->flash_sale_limit }} {{ __('items') }}</p>
                                                </div>
                                            </li>
                                            <li>
                                                <div class="icon-list">
                                                    <span class="icon"><i class="fi fi-rr-check"></i></span>
                                                    <p class="text">{{ __('Referral Level:') }} {{ $plan->referral_level ? $plan->referral_level . ' ' . __('Level') : __('No Referral Commission') }}</p>
                                                </div>
                                            </li>
                                            <li>
                                                <div class="icon-list">
                                                    <span class="icon"><i class="fi fi-rr-check"></i></span>
                                                    <p class="text">{{ __('Commission Fee:') }} {{ ($plan->charge_type == 'amount' ? $currencySymbol : '') . $plan->charge_value . ($plan->charge_type == 'percentage' ? '%' : '') }}</p>
                                                </div>
                                            </li>
                                            @foreach (json_decode($plan->features) as $feature)
                                                <li>
                                                    <div class="icon-list">
                                                        <span class="icon"><i class="fi fi-rr-check"></i></span>
                                                        <p class="text">{{ $feature }}</p>
                                                    </div>
                                                </li>
                                            @endforeach
                                        </ul>
                                    </div>
                                </div>
                            </div>
                        @empty
                            <x-luminous.no-data-found has-bg type="{{ __('Subscription') }}" class="" />
                        @endforelse
                    </div>
                </div>
            </div>
        </div>
    </section>
    <!-- Subscription plan section end -->
@endsection