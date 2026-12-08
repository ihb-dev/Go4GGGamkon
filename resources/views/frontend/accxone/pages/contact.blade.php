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
    <!-- Contact section start -->
    <section class="contact-section section_space-py">
        <div class="container">
            <div class="contact-main-box">
                <div class="row justify-content-center">
                    <div class="col-xxl-10">
                        <div class="row g-50">
                            <div class="col-xxl-6 col-xl-6 col-lg-6">
                                <div class="contact-left-contents h-100 wow fadeInLeft" data-wow-delay="0.5s">
                                    <div class="title_mb">
                                        <div class="section-header">
                                            <h2 class="section-title mb-20">{{ $data['left_title'] ?? __('Get In Touch') }}
                                            </h2>
                                        </div>
                                        <p>{{ __('We are here to help you with any questions or concerns you may have. Please feel') }}
                                        </p>
                                    </div>
                                    <div class="contact-info has_fade_anim">
                                        <div class="item">
                                            <div class="icon">
                                                <span><i class="{{ $data['email_icon'] }}"></i></span>
                                            </div>
                                            <div class="content">
                                                <h3 class="title">{{ __('Mail Address') }}</h3>
                                                <span class="info"><a
                                                        href="mailto:{{ $data['email'] }}">{{ $data['email'] }}</a></span>
                                            </div>
                                        </div>
                                        <div class="item">
                                            <div class="icon">
                                                <span><i class="{{ $data['phone_icon'] }}"></i></span>
                                            </div>
                                            <div class="content">
                                                <h3 class="title">{{ __('Phone Number') }}</h3>
                                                <span class="info"><a
                                                        href="tel:{{ $data['phone'] }}">{{ $data['phone'] }}</a></span>
                                            </div>
                                        </div>
                                        <div class="item">
                                            <div class="icon">
                                                <span><i class="{{ $data['location_icon'] }}"></i></span>
                                            </div>
                                            <div class="content">
                                                <h3 class="title">{{ __('Office Address') }}</h3>
                                                <span class="info">{{ $data['location'] }}</span>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="col-xxl-6 col-xl-6 col-lg-6">
                                <div class="contact-form-contents h-100 wow fadeInRight" data-wow-delay="0.5s">
                                    <form action="{{ route('mail-send') }}" method="POST">
                                        @csrf
                                        <div class="row gy-3">
                                            <div class="col-xxl-12">
                                                <div class="td-form-group has-right-icon">
                                                    <label class="input-label">{{ __('Name') }} <span>*</span></label>
                                                    <div class="input-field">
                                                        <input type="text" name="name" class="form-control" required>
                                                    </div>
                                                    <p class="feedback-invalid d-none">{{ __('This field is required') }}
                                                    </p>
                                                </div>
                                            </div>
                                            <div class="col-xxl-12">
                                                <div class="td-form-group">
                                                    <label class="input-label">{{ __('Email') }} <span>*</span></label>
                                                    <div class="input-field">
                                                        <input type="email" name="email" class="form-control" required>
                                                    </div>
                                                    <p class="feedback-invalid d-none">{{ __('This field is required') }}
                                                    </p>
                                                </div>
                                            </div>
                                            <div class="col-xxl-12">
                                                <div class="td-form-group">
                                                    <label class="input-label">{{ __('Subject') }}<span>*</span></label>
                                                    <div class="input-field">
                                                        <input type="text" name="subject" class="form-control" required>
                                                    </div>
                                                    <p class="feedback-invalid d-none">{{ __('This field is required') }}
                                                    </p>
                                                </div>
                                            </div>
                                            <div class="col-xxl-12">
                                                <div class="td-form-group">
                                                    <label class="input-label">{{ __('Message') }} <span>*</span></label>
                                                    <div class="input-field">
                                                        <textarea name="msg" rows="4" required></textarea>
                                                    </div>
                                                    <p class="feedback-invalid d-none">{{ __('This field is required') }}
                                                    </p>
                                                </div>
                                            </div>
                                            @if ($googleReCaptcha)
                                                <div class="g-recaptcha mb-3" id="feedback-recaptcha"
                                                    data-sitekey="{{ json_decode($googleReCaptcha->data, true)['site_key'] }}">
                                                </div>
                                            @endif
                                        </div>
                                        <div class="btn-inner mt-30">
                                            <button type="submit" class="primary-button btn-md">
                                                <span
                                                    class="btn-text">{{ __($data['form_button_title']) ?? __('Send Messages') }}</span>
                                            </button>
                                        </div>
                                    </form>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
    <!-- Contact section end -->
@endsection
@push('js')
    @if ($googleReCaptcha)
        <script src="https://www.google.com/recaptcha/api.js" async defer></script>
    @endif
@endpush
