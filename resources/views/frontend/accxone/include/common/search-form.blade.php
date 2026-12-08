<form @class([$searchFormClass ?? 'search']) method="get" action="{{ route('search.listing') }}">
    <input autocomplete="off" type="text" name="q" value="{{ request('q') }}" required
        placeholder="{{ __('Search game in Accxone') }}">
    <input type="hidden" name="category" id="headerSearchFormCategory" value="all">

    @if (!isset($fromMobileSearchModal))
        <div class="vertical-bar"></div>
    @endif

    @php
        $category = request('category', __('All Category'));
        $category = is_object($category) ? $category->name : ucwords($category);
    @endphp
    @if (isset($fromMobileSearchModal))
        <div class="search-modal-buttons">
    @endif
    <button type="button" class="search-dropdown" data-value="{{ $category }}">
        {{ $category }}
        <span class="arrow">
            <svg width="12" height="8" viewBox="0 0 12 8" fill="none" xmlns="http://www.w3.org/2000/svg">
                <path d="M11 1.5C11 1.5 7.3175 6.5 6 6.5C4.6825 6.5 1 1.5 1 1.5" stroke="white" stroke-width="1.25"
                    stroke-linecap="round" stroke-linejoin="round" />
            </svg>
        </span>
    </button>
    <button aria-label="Search" class="search-button">
        <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 16 16" fill="none">
            <g clip-path="url(#clip0_296_2014)">
                <path
                    d="M11.6654 11.6667L14.6654 14.6667M13.332 7.33337C13.332 5.74207 12.6999 4.21595 11.5747 3.09073C10.4495 1.96551 8.92333 1.33337 7.33203 1.33337C5.74073 1.33337 4.21461 1.96551 3.08939 3.09073C1.96417 4.21595 1.33203 5.74207 1.33203 7.33337C1.33203 8.92467 1.96417 10.4508 3.08939 11.576C4.21461 12.7012 5.74073 13.3334 7.33203 13.3334C8.92333 13.3334 10.4495 12.7012 11.5747 11.576C12.6999 10.4508 13.332 8.92467 13.332 7.33337Z"
                    stroke="white" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" />
            </g>
            <defs>
                <clipPath id="clip0_296_2014">
                    <rect width="16" height="16" fill="white" />
                </clipPath>
            </defs>
        </svg>
        @isset($fromMobileSearchModal)
            {{ __('Search') }}
        @endisset
    </button>
    @if (isset($fromMobileSearchModal))
        </div>
    @endif
    <div class="search-suggestion-box">
        @if (getRecentSearch())
            <div class="top-search mb-3">
                <h6>{{ __('Recently Search') }}</h6>
                <div class="top-search-buttons">
                    @foreach (getRecentSearch() as $item)
                        @php
                            $searchItem = is_string($item) ? $item : $item->search;
                        @endphp
                        <div class="top-search-button cursor-pointer">
                            <span
                                onclick="window.location.href = '{{ route('search.listing', ['q' => $searchItem]) }}';">{{ $searchItem }}</span>
                            <button type="button" class=""
                                href="{{ route('search.listing', ['q' => $searchItem]) }}">
                                <span class="close recent-search-remove-btn" data-value="{{ $item }}"><img
                                        src="{{ themeAsset('images/icon/humbleicons--times.svg') }}"
                                        alt="CROSS ICON"></span>
                            </button>
                        </div>
                    @endforeach
                </div>
            </div>
        @endif
        <div class="top-search">
            <h6>{{ __('Top Search') }}</h6>
            <div class="top-search-buttons">
                @foreach (getTopSearch() as $key => $item)
                    <a href="{{ route('search.listing', ['q' => $item->query]) }}" class="top-search-button">
                        {{ $item->query }}
                    </a>
                @endforeach
            </div>
        </div>
    </div>
    <div class="search-dropdown-lists">
        @include('frontend::include.common.category')
    </div>
</form>
