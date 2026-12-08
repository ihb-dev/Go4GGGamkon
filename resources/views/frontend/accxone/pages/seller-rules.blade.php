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
    @php
        $landingContent = getLandingContents('what-i-can-do');
    @endphp
    <section class="sellers-rules-section section_space-py">
        <div class="container">
            <div class="row gy-30 align-items-center">
                <div class="col-xxl-6 col-xl-6 col-lg-6">
                    <div class="sellers-rules-wrapper">
                        <div class="section-header title_mb">
                            <h2 class="section-title">{{ $data['title'] ?? 'Seller Rules' }}</h2>
                        </div>
                        <div class="sellers-rules-list">
                            <ul>
                                @php $idx = 0; @endphp
                                @forelse ($landingContent as $content)
                                    @php $idx++; @endphp
                                    <li>
                                        <div class="list-info">
                                            <div class="icon">
                                                <span>{{ $idx }}</span>
                                            </div>
                                            <div class="contents">
                                                <h3 class="title">{{ $content->title }}</h3>
                                                <p class="description">{{ $content->description }}</p>
                                            </div>
                                        </div>
                                    </li>
                                @empty
                                    <li>
                                        <x-luminous.no-data-found type="Seller Rules" />
                                    </li>
                                @endforelse
                            </ul>
                        </div>
                    </div>
                </div>
                <div class="col-xxl-6 col-xl-6 col-lg-6">
                    <div class="sellers-rules-thumb-box">
                        <div class="sellers-rules-thumb">
                            <img src="{{ asset($data->right_image) }}" alt="Sellers Rules Thumb">
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
@endsection
