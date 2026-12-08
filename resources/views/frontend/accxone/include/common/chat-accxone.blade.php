@php
    $hasUnreadChats = collect($allChats)->contains(fn($c) => $c->receiver_id == auth()->id() && !$c->seen);
@endphp

<div class="quick-panel-drop dropdown">
    <div class="quick-drop-item">
        <button type="button" class="action-icon dropdown-toggle" data-bs-toggle="dropdown" aria-expanded="false"
            id="chatDropdown">
            <i class="fi fi-rr-comment"></i>
        </button>

        @if ($hasUnreadChats)
            <span class="quick-drop-dot"></span>
        @endif

        <div class="header-chat-panel dropdown-menu" aria-labelledby="chatDropdown">
            <div class="inner">
                <div class="dropdown-top">
                    <h4 class="title">{{ __('Chat') }}</h4>
                    <a href="{{ buyerSellerRoute('chat.index') }}" class="view-all">{{ __('View All Chat') }}</a>
                </div>

                <div class="chat-list">
                    @forelse ($allChats as $chat)
                        @php
                            $otherUser = $chat->role == 'sender' ? $chat->receiver : $chat->sender;
                            $isUnread = $chat->receiver_id == auth()->id() && !$chat->seen;
                        @endphp

                        <a href="{{ buyerSellerRoute('chat.index', $otherUser?->username) }}"
                            class="chat-item {{ $isUnread ? 'active' : '' }}">
                            <img src="{{ $otherUser?->avatar_path }}"
                                alt="{{ $otherUser?->full_name ?? 'Deleted User' }}">
                            <div class="chat-content">
                                <h4>{{ $otherUser?->full_name ?? __('Deleted User') }}</h4>
                                <p class="{{ $chat->seen ? 'has-seen' : '' }}">{{ Str::limit($chat->message, 35) }}</p>
                            </div>
                            <span class="time">{{ \Carbon\Carbon::parse($chat->created_at)->diffForHumans() }}</span>
                        </a>
                    @empty
                        <div class="text-center my-4">{{ __('No Chat Found!') }}</div>
                    @endforelse
                </div>
            </div>
        </div>
    </div>
</div>
