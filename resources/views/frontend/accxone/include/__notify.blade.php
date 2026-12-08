{{-- filepath: e:\laragon\www\gamkon\resources\views\frontend\accxone\include\__notify.blade.php --}}
<div class="alert-show-status">
    @if (session('notify'))
        @php
            $notification = session('notify');
            $alertClass = $notification['type'] == 'success' ? 'has-success' : 'has-danger';
            $alertTitle = $notification['title'];
            $bgImage =
                $notification['type'] == 'success'
                    ? themeAsset('images/bg-img/success-img-bg.png')
                    : themeAsset('images/bg-img/error-img-bg.png');
            $iconImage =
                $notification['type'] == 'success'
                    ? themeAsset('images/icon/alert-success-icon.svg')
                    : themeAsset('images/icon/alert-error-icon.svg');
        @endphp
        @php($randId = str()->random(5))
        <div class="td-alert-box {{ $alertClass }}" id="notification-{{ $randId }}"
            data-background="{{ $bgImage }}">
            <div class="alert-content">
                <div class="alert-icon">
                    <img src="{{ $iconImage }}" alt="">
                </div>
                <div class="contents">
                    <h6 class="alert-title">{{ ucfirst($alertTitle) }}</h6>
                    <p class="alert-message">{{ ucfirst($notification['message']) }}</p>
                </div>
            </div>
            <button class="close-btn" data-id="{{ $randId }}">
                <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 20 20"
                    fill="none">
                    <path
                        d="M10.0007 11.1667L5.91732 15.25C5.76454 15.4028 5.5701 15.4792 5.33398 15.4792C5.09787 15.4792 4.90343 15.4028 4.75065 15.25C4.59787 15.0972 4.52148 14.9028 4.52148 14.6667C4.52148 14.4306 4.59787 14.2361 4.75065 14.0833L8.83398 10L4.75065 5.91666C4.59787 5.76388 4.52148 5.56944 4.52148 5.33333C4.52148 5.09722 4.59787 4.90277 4.75065 4.74999C4.90343 4.59722 5.09787 4.52083 5.33398 4.52083C5.5701 4.52083 5.76454 4.59722 5.91732 4.74999L10.0007 8.83333L14.084 4.74999C14.2368 4.59722 14.4312 4.52083 14.6673 4.52083C14.9034 4.52083 15.0979 4.59722 15.2507 4.74999C15.4034 4.90277 15.4798 5.09722 15.4798 5.33333C15.4798 5.56944 15.4034 5.76388 15.2507 5.91666L11.1673 10L15.2507 14.0833C15.4034 14.2361 15.4798 14.4306 15.4798 14.6667C15.4798 14.9028 15.4034 15.0972 15.2507 15.25C15.0979 15.4028 14.9034 15.4792 14.6673 15.4792C14.4312 15.4792 14.2368 15.4028 14.084 15.25L10.0007 11.1667Z"
                        fill="#DC3545"></path>
                </svg>
            </button>
        </div>
    @endif
    @if ($errors->any())
        @foreach ($errors->all() as $error)
            <div class="td-alert-box has-danger" id="notification-{{ $loop->index }}"
                data-background="{{ themeAsset('images/bg-img/error-img-bg.png') }}"
                style="margin-top: {{ $loop->index * 4 }}rem">
                <div class="alert-content">
                    <div class="alert-icon">
                        <img src="{{ themeAsset('images/icon/alert-error-icon.svg') }}" alt="">
                    </div>
                    <div class="contents">
                        <h6 class="alert-title">{{ __('Validation Failed') }}</h6>
                        <p class="alert-message">{{ ucfirst($error) }}</p>
                    </div>
                </div>
                <button class="close-btn" data-id="{{ $loop->index }}">
                    <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 20 20"
                        fill="none">
                        <path
                            d="M10.0007 11.1667L5.91732 15.25C5.76454 15.4028 5.5701 15.4792 5.33398 15.4792C5.09787 15.4792 4.90343 15.4028 4.75065 15.25C4.59787 15.0972 4.52148 14.9028 4.52148 14.6667C4.52148 14.4306 4.59787 14.2361 4.75065 14.0833L8.83398 10L4.75065 5.91666C4.59787 5.76388 4.52148 5.56944 4.52148 5.33333C4.52148 5.09722 4.59787 4.90277 4.75065 4.74999C4.90343 4.59722 5.09787 4.52083 5.33398 4.52083C5.5701 4.52083 5.76454 4.59722 5.91732 4.74999L10.0007 8.83333L14.084 4.74999C14.2368 4.59722 14.4312 4.52083 14.6673 4.52083C14.9034 4.52083 15.0979 4.59722 15.2507 4.74999C15.4034 4.90277 15.4798 5.09722 15.4798 5.33333C15.4798 5.56944 15.4034 5.76388 15.2507 5.91666L11.1673 10L15.2507 14.0833C15.4034 14.2361 15.4798 14.4306 15.4798 14.6667C15.4798 14.9028 15.4034 15.0972 15.2507 15.25C15.0979 15.4028 14.9034 15.4792 14.6673 15.4792C14.4312 15.4792 14.2368 15.4028 14.084 15.25L10.0007 11.1667Z"
                            fill="#DC3545"></path>
                    </svg>
                </button>
            </div>
        @endforeach
    @endif
</div>

@push('js_after')
    <script>
        "use strict";
        $(document).ready(function() {
            setTimeout(function() {
                $('.td-alert-box').fadeOut('slow');
            }, 5000);

            $(document).on('click', '.td-alert-box .close-btn', function() {
                $(this).closest('.td-alert-box').hide()
            })
        });

        function showNotification(type, message, link = false) {
            var alertClass = type === 'success' ? 'has-success' : (type === 'warning' ? 'has-warning' : (type === 'info' ?
                'has-info' : 'has-danger'));
            var alertTitle = type === 'success' ? 'Success' : (type === 'warning' ? 'Warning' : (type === 'info' ? 'Info' :
                'Error'));
            var randId = Date.now();

            var bgImages = {
                'success': '{{ themeAsset('images/bg-img/success-img-bg.png') }}',
                'warning': '{{ themeAsset('images/bg-img/warning-img-bg.png') }}',
                'danger': '{{ themeAsset('images/bg-img/error-img-bg.png') }}',
                'info': '{{ themeAsset('images/bg-img/primary-img-bg.png') }}'
            };
            var iconImages = {
                'success': '{{ themeAsset('images/icon/alert-success-icon.svg') }}',
                'warning': '{{ themeAsset('images/icon/alert-warning-icon.svg') }}',
                'danger': '{{ themeAsset('images/icon/alert-error-icon.svg') }}',
                'info': '{{ themeAsset('images/icon/alert-primary-icon.svg') }}'
            };

            var bgKey = type === 'error' ? 'danger' : type;
            var linkHtml = link ? `<a href="${link}" class="open-here">
                <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none">
                    <path d="M18 13V19C18 19.5304 17.7893 20.0391 17.4142 20.4142C17.0391 20.7893 16.5304 21 16 21H5C4.46957 21 3.96086 20.7893 3.58579 20.4142C3.21071 20.0391 3 19.5304 3 19V8C3 7.46957 3.21071 6.96086 3.58579 6.58579C3.96086 6.21071 4.46957 6 5 6H11" stroke="white" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"></path>
                    <path d="M15 3H21V9" stroke="white" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"></path>
                    <path d="M10 14L21 3" stroke="white" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"></path>
                </svg>
            </a>` : '';

            var notificationHtml = `<div class="td-alert-box ${alertClass}" id="notification-${randId}" data-background="${bgImages[bgKey] || bgImages['danger']}">
                <div class="alert-content">
                    <div class="alert-icon">
                        <img src="${iconImages[bgKey] || iconImages['danger']}" alt="">
                    </div>
                    <div class="contents">
                        <h6 class="alert-title">${alertTitle}</h6>
                        <p class="alert-message">${message.charAt(0).toUpperCase() + message.slice(1)}</p>
                    </div>
                </div>
                <button class="close-btn" data-id="${randId}">
                    <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 20 20" fill="none">
                        <path d="M10.0007 11.1667L5.91732 15.25C5.76454 15.4028 5.5701 15.4792 5.33398 15.4792C5.09787 15.4792 4.90343 15.4028 4.75065 15.25C4.59787 15.0972 4.52148 14.9028 4.52148 14.6667C4.52148 14.4306 4.59787 14.2361 4.75065 14.0833L8.83398 10L4.75065 5.91666C4.59787 5.76388 4.52148 5.56944 4.52148 5.33333C4.52148 5.09722 4.59787 4.90277 4.75065 4.74999C4.90343 4.59722 5.09787 4.52083 5.33398 4.52083C5.5701 4.52083 5.76454 4.59722 5.91732 4.74999L10.0007 8.83333L14.084 4.74999C14.2368 4.59722 14.4312 4.52083 14.6673 4.52083C14.9034 4.52083 15.0979 4.59722 15.2507 4.74999C15.4034 4.90277 15.4798 5.09722 15.4798 5.33333C15.4798 5.56944 15.4034 5.76388 15.2507 5.91666L11.1673 10L15.2507 14.0833C15.4034 14.2361 15.4798 14.4306 15.4798 14.6667C15.4798 14.9028 15.4034 15.0972 15.2507 15.25C15.0979 15.4028 14.9034 15.4792 14.6673 15.4792C14.4312 15.4792 14.2368 15.4028 14.084 15.25L10.0007 11.1667Z" fill="#DC3545"></path>
                    </svg>
                </button>
                ${linkHtml}
            </div>`;

            $('.alert-show-status').append(notificationHtml).show();
            $(`#notification-${randId}`).fadeOut(5000);
            loadBgImage();
        }
    </script>
@endpush
