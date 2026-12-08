@extends('frontend::pages.index')
@section('title')
    {{ $data['title'] }}
@endsection
@section('meta_keywords')
    {{ $data['meta_keywords'] }}
@endsection
@section('meta_description')
    {{ $data['meta_description'] }}
@endsection

@section('page-content')
    <!-- About banner section start -->
    <section class="about-banner-section fix">
        <div class="container">
            <div class="row align-items-start gy-30">
                <div class="col-xxl-7 col-xl-6 col-lg-6">
                    <div class="about-banner-contents">
                        <h1 class="ttile">{{ $data['left_title'] ?? '' }}</h1>
                        <p class="description">{{ $data['left_description'] ?? '' }}</p>
                        <div class="btn-inner">
                            <div class="btn-wrap">
                                @if (!empty($data['about_us_button_level']))
                                    <a class="primary-button" href="{{ $data['about_us_button_url'] ?? '#' }}"
                                        target="{{ $data['about_us_button_target'] ?? '_self' }}">
                                        <span class="btn-text">{{ $data['about_us_button_level'] }}</span>
                                    </a>
                                @endif
                                @if (!empty($data['about_us_right_button_level']))
                                    <a class="primary-button border-light-btn"
                                        href="{{ $data['about_us_right_button_url'] ?? '#' }}"
                                        target="{{ $data['about_us_right_button_target'] ?? '_self' }}">
                                        <span class="btn-text">{{ $data['about_us_right_button_level'] }}</span>
                                    </a>
                                @endif
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-xxl-5 col-xl-6 col-lg-6">
                    <div class="about-banner-img-wrapper">
                        <div class="about-banner-img">
                            @if (!empty($data['right_top_img']))
                                <img src="{{ asset($data['right_top_img']) }}" alt="about banner">
                            @endif
                        </div>
                        <div class="round-shape">
                            @if (!empty($data['right_background_image']))
                                <img src="{{ asset($data['right_background_image']) }}" alt="about banner">
                            @endif
                        </div>
                    </div>
                </div>
            </div>
        </div>
        @if (!empty($data['right_image_level']) || !empty($data['right_image_title']) || !empty($data['total_seller_description']))
            <div class="ban-seller-card">
                <div class="icon">
                    @if (!empty($data['right_box_img']))
                        <img src="{{ asset($data['right_box_img']) }}" alt="icon">
                    @endif
                </div>
                <div class="info">
                    <h3>{{ $data['right_image_level'] ?? '' }}</h3>
                    <p>{{ $data['right_image_title'] ?? '' }}</p>
                </div>
                <div class="contents">
                    <p>{{ $data['total_seller_description'] ?? '' }}</p>
                </div>
            </div>
        @endif
    </section>
    <!-- About banner section end -->

    <!-- Stats section start -->
    <div class="stats-section gray-bg section_space-py">
        <div class="container">
            <div class="stats-grid">
                <div class="row gy-30">
                    <div class="col-xxl-3 col-xl-3 col-lg-3 col-md-6 col-sm-6">
                        <div class="stat">
                            <span class="stat-number">{{ $data['stat_1_number'] ?? '10K+' }}</span>
                            <span class="stat-label">{{ $data['stat_1_label'] ?? __('Awards Rewarded') }}</span>
                        </div>
                    </div>
                    <div class="col-xxl-3 col-xl-3 col-lg-3 col-md-6 col-sm-6">
                        <div class="stat">
                            <span class="stat-number">{{ $data['stat_2_number'] ?? '500K+' }}</span>
                            <span class="stat-label">{{ $data['stat_2_label'] ?? __('Games and Item') }}</span>
                        </div>
                    </div>
                    <div class="col-xxl-3 col-xl-3 col-lg-3 col-md-6 col-sm-6">
                        <div class="stat">
                            <span class="stat-number">{{ $data['stat_3_number'] ?? '$50M+' }}</span>
                            <span class="stat-label">{{ $data['stat_3_label'] ?? __('Happy Client') }}</span>
                        </div>
                    </div>
                    <div class="col-xxl-3 col-xl-3 col-lg-3 col-md-6 col-sm-6">
                        <div class="stat">
                            <span class="stat-number">{{ $data['stat_4_number'] ?? '200K' }}</span>
                            <span class="stat-label">{{ $data['stat_4_label'] ?? __('Users') }}</span>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <!-- Stats section end -->

    <!-- About page contents start -->
    @if (!empty($data['content']))
        <div class="about-page-contents section_space-py">
            <div class="container">
                <div class="page-contents">
                    <article>
                        {!! $data['content'] !!}
                    </article>
                </div>
            </div>
        </div>
    @endif
    <!-- About page contents end -->

    <!-- section  -->
    @if (isset($data['section_id']) && $data['section_id'])
        @php
            $section_ids = is_array(json_decode($data['section_id'])) ? json_decode($data['section_id']) : [];
            $commaIds = implode(',', $section_ids);
            $sections = \App\Models\LandingPage::whereIn('id', $section_ids)
                ->when($commaIds != null && !blank($commaIds), function ($query) use ($commaIds) {
                    $query->orderByRaw("FIELD(id, $commaIds)");
                })
                ->get();
            $flashSellListing = \App\Models\Listing::public()->where('is_flash', true)->latest()->get();
        @endphp
        @foreach ($sections as $section)
            @include('frontend::home.include.__' . $section->code, [
                'data' => json_decode($section->data, true),
            ])
        @endforeach
    @endif
    <!-- section end-->
@endsection