@if (setting('language_switcher', 'permission'))
    <div class="language-button {{ $langSwitcherClass ?? '' }}">
        <div class="custom-language-dropdown">
            <button type="button" class="button-trigger">
                {{ strtoupper(substr(app()->getLocale(), 0, 2)) }}
            </button>
            <div class="language-dropdown">
                <ul>
                    @foreach (\App\Models\Language::where('status', 1)->get() as $lang)
                        <li>
                            <a href="{{ route('language-update', ['name' => $lang->locale]) }}"
                                @class(['active' => app()->getLocale() == $lang->locale])>
                                {{ $lang->name }}
                            </a>
                        </li>
                    @endforeach
                </ul>
            </div>
        </div>
    </div>
@endif
