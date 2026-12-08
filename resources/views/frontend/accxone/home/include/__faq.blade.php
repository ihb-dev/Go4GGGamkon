@php
    if (!$data) {
        $data = getLandingData('faq');
    }
@endphp

<!-- faq area start -->
<section class="faq-section section_space-py {{ isset($bgClass) ? $bgClass : '' }}">
    <div class="container">
        <div class="row gy-30 align-items-center">
            <div class="col-xxl-6 col-xl-5 col-lg-5">
                <div class="faq-question-box">
                    <div class="faq-question-thumb">
                        <img src="{{ $data['left_img'] ? asset($data['left_img']) : themeAsset('images/faq/faq-thumb.png') }}"
                            alt="Icon Question">
                    </div>
                </div>
            </div>
            <div class="col-xxl-6 col-xl-7 col-lg-7">
                <div class="faq-accordion-wrapper">
                    <div class="section-header title_mb">
                        <h2 class="section-title">{{ $data['title'] ?? __('Frequently Asked Questions') }}</h2>
                    </div>
                    <div class="faq-style-one">
                        <div class="accordion" id="accordionExample">
                            @php
                                $faqs = getLandingContents('faq');
                            @endphp
                            @forelse ($faqs as $index => $faq)
                                @php
                                    $open = $index == 0;
                                    $collapseId = 'collapse' . $index;
                                @endphp
                                <div class="accordion-item {{ $open ? 'accordion-active' : '' }}">
                                    <h2 class="accordion-header" id="heading{{ $index }}">
                                        <button class="accordion-button {{ $open ? '' : 'collapsed' }}" type="button"
                                            data-bs-toggle="collapse" data-bs-target="#{{ $collapseId }}"
                                            aria-expanded="{{ $open ? 'true' : 'false' }}"
                                            aria-controls="{{ $collapseId }}">
                                            {{ $faq->title }}
                                        </button>
                                    </h2>
                                    <div id="{{ $collapseId }}"
                                        class="accordion-collapse collapse {{ $open ? 'show' : '' }}"
                                        aria-labelledby="heading{{ $index }}"
                                        data-bs-parent="#accordionExample">
                                        <div class="accordion-body">
                                            <p class="description">{!! $faq->description !!}</p>
                                        </div>
                                    </div>
                                </div>
                            @empty
                                <x-luminous.no-data-found type="FAQ" />
                            @endforelse
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>
<!-- faq area end -->
