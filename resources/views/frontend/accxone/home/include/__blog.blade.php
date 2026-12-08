@php
    $blogs = \App\Models\Blog::where('locale', app()->getLocale())
        ->latest()
        ->paginate(4);
    if (!$data) {
        $data = getLandingData('blog');
    }
@endphp
<section class="td-blog-section section_space-py {{ isset($bgClass) ? $bgClass : '' }}">
    <div class="container">
        <div class="row title_mb align-items-center">
            <div class="col-xxl-6 col-xl-6 col-lg-6">
                <div class="section-header">
                    <h2 class="section-title wow img-custom-anim-left" data-wow-duration="1s" data-wow-delay="0.1s">
                        {{ $data['title'] }}</h2>
                </div>
            </div>
            <div class="col-xxl-6 col-xl-6 col-lg-6">
                <div class="view-all-link text-md-end wow img-custom-anim-right" data-wow-duration="1s"
                    data-wow-delay="0.2s">
                    <a href="{{ route('page', 'blog') }}" class="view-all-btn">{{ __('View All') }}</a>
                </div>
            </div>
        </div>
        <div class="row gy-30">
            @forelse($blogs as $blog)
                @include('frontend::pages.include.__blog-card')
            @empty
                <x-luminous.no-data-found type="{{ __('Blog Posts') }}" />
            @endforelse
        </div>
    </div>
</section>
