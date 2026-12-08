<div class="col-xxl-3 col-xl-4 col-lg-4 col-md-6">
    <article class="single-blog-item wow fadeInUp" data-wow-delay="{{ 0.3 + $loop->index * 0.1 }}s">
        <div class="blog-thumb">
            <a href="{{ route('blog-details', $blog->slug) }}">
                <img src="{{ asset($blog->cover) }}" alt="{{ $blog->title }}">
            </a>
        </div>
        <div class="blog-contents">
            <div class="blog-date">
                <i class="fa-regular fa-clock"></i>
                <span>{{ now()->parse($blog->created_at)->format('jS M, Y') }}</span>
            </div>
            <h3 class="title">
                <a href="{{ route('blog-details', $blog->slug) }}">{{ $blog->title }}</a>
            </h3>
            @if ($blog->details)
                <p class="description">{{ Str::limit(strip_tags($blog->details), 90) }}</p>
            @endif
        </div>
    </article>
</div>
