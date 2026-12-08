@php
    $hasUnreadNotifications = collect($latestNotifications)->contains(fn($n) => !$n->read);

    // Used to keep your existing icon->color semantics.
    $iconColorMap = [
        'check-circle' => 'success',
        'wallet' => 'primary',
        'newspaper' => 'info',
        'user-plus' => 'primary',
        'message-circle' => 'info',
        'shopping-cart' => 'primary',
        'package' => 'pending',
        'gift' => 'success',
    ];
@endphp

<div class="quick-panel-drop dropdown">
    <div class="quick-drop-item">
        <button type="button" class="action-icon dropdown-toggle" data-bs-toggle="dropdown" aria-expanded="false"
            id="notificationDropdown">
            <i class="fi fi-rr-bell"></i>
        </button>

        @if ($hasUnreadNotifications)
            <span class="quick-drop-dot"></span>
        @endif

        <div class="notification-panel dropdown-menu" aria-labelledby="notificationDropdown">
            <div class="inner">
                <div class="dropdown-top">
                    <h4 class="title">{{ __('Notifications') }}</h4>
                    <button type="button" class="notification-btn-close notifications-dropdown-close d-none">
                        <i class="fi fi-rr-comment"></i>
                    </button>
                </div>

                <div class="notifications-buttons">
                    <a href="{{ buyerSellerRoute('read-notification', 0) }}" class="view-all">
                        {{ __('Mark All as Read') }}
                    </a>
                </div>

                <div class="notifications-middle">
                    <div class="notifications-lists">
                        @forelse ($latestNotifications as $notification)
                            @php
                                $time = str($notification->created_at->diffForHumans())->remove(' ago');
                                $shortTime = str($time)->before(' ') . ' ' . str($time)->after(' ')->charAt(0);
                            @endphp

                            <a class="notification-item"
                                href="{{ buyerSellerRoute('read-notification', $notification->id) }}">
                                <div class="single-notification {{ $notification->read ? '' : 'is-unread' }}">
                                    <div class="icon {{ $iconColorMap[$notification->icon] ?? 'info' }}">
                                        <img src="{{ themeAsset('images/icon/notification.svg') }}"
                                            alt="Notification Icon">
                                    </div>

                                    <div class="contents">
                                        <div class="texts">
                                            <h5 class="title">{{ $notification->title }}</h5>
                                            <small class="time">{{ $shortTime }}</small>
                                        </div>
                                    </div>
                                </div>
                            </a>
                        @empty
                            <div class="text-center my-4">{{ __('No Notification Found!') }}</div>
                        @endforelse
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
