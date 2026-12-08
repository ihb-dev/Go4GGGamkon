@extends('frontend::layouts.app')
@section('title')
    {{ $blog->title }}
@endsection
@section('meta_keywords', $data['meta_keywords'] ?? '')
@section('meta_description', $data['meta_description'])
@section('content')
    <main>
        @include('frontend::common.page-header', [
            'title' => $blog->title,
        ])

        <!-- Postbox details area start -->
        <section class="postbox-section section_space-py">
            <div class="container">
                <div class="postbox-wrapper" >
                    <div class="row justify-content-center">
                        <div class="col-lg-8">
                            <div class="postbox-main-wrapper">
                                <div class="postbox-main-contents">
                                    <h3 class="mb-15 text-center">{{ $blog->title }}</h3>
                                    <p style="font-weight: 500;" class="text-center">{{ __('Date') }}: <span
                                            style="color: #FF5463;">{{ \Carbon\Carbon::parse($blog->created_at)->format('d F, Y') }}</span>
                                    </p>
                                    <hr style="border-style: dashed;">
                                    <figure>
                                        <img src="{{ asset($blog->cover) }}" alt="{{ $blog->title }}">
                                    </figure>
                                    {!! $blog->details !!}
                                </div>
                                <div class="postbox-share-wrapper mt-30">
                                    <div class="postbox-share">
                                        <h6>{{ __('Share On') }}:</h6>
                                        <div class="postbox-share-social">
                                            <a href="https://www.facebook.com/sharer/sharer.php?u={{ urlencode(route('blog-details', $blog->slug)) }}"
                                                target="_blank"><i class="fa-brands fa-facebook"></i></a>
                                            <a href="https://wa.me/?text={{ urlencode($blog->title . ' ' . route('blog-details', $blog->slug)) }}"
                                                target="_blank"><i class="fa-brands fa-whatsapp"></i></a>
                                            <a href="https://twitter.com/intent/tweet?text={{ urlencode($blog->title) }}&url={{ urlencode(route('blog-details', $blog->slug)) }}"
                                                target="_blank"><i class="fa-brands fa-x-twitter"></i></a>
                                            <a href="https://www.linkedin.com/shareArticle?mini=true&url={{ urlencode(route('blog-details', $blog->slug)) }}&title={{ urlencode($blog->title) }}"
                                                target="_blank"><i class="fa-brands fa-linkedin"></i></a>
                                            <a href="javascript:void(0)"
                                                onclick="navigator.share({ title: '{{ $blog->title }}', url: '{{ route('blog-details', $blog->slug) }}' })"><i
                                                    class="fa-solid fa-share-nodes"></i></a>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>
        <!-- Postbox details area end -->

    </main>
@endsection
