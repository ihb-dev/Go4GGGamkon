@if ($paginator->hasPages())
    <!-- Pagination start -->
    <div class="td-pagination mt-30 d-flex justify-content-center">
        <nav>
            <ul>
                {{-- First Page Link --}}
                <li>
                    @if ($paginator->onFirstPage())
                        <span class="page-prev disabled">
                            <i class="fa-solid fa-angles-left"></i>
                        </span>
                    @else
                        <a href="{{ $paginator->url(1) }}" class="page-prev">
                            <i class="fa-solid fa-angles-left"></i>
                        </a>
                    @endif
                </li>

                {{-- Previous Page Link --}}
                <li>
                    @if ($paginator->onFirstPage())
                        <span class="page-prev disabled">
                            <i class="fa-solid fa-angle-left"></i>
                        </span>
                    @else
                        <a href="{{ $paginator->previousPageUrl() }}" rel="prev" class="page-prev">
                            <i class="fa-solid fa-angle-left"></i>
                        </a>
                    @endif
                </li>

                {{-- Pagination Elements --}}
                @foreach ($elements as $element)
                    {{-- Array Of Links --}}
                    @if (is_array($element))
                        @foreach ($element as $page => $url)
                            <li>
                                @if ($page == $paginator->currentPage())
                                    <span class="current">{{ $page }}</span>
                                @else
                                    <a href="{{ $url }}">{{ $page }}</a>
                                @endif
                            </li>
                        @endforeach
                    @endif

                    {{-- Three Dots Separator --}}
                    @if (is_string($element))
                        <li>
                            <a href="#">{{ $element }}</a>
                        </li>
                    @endif
                @endforeach

                {{-- Next Page Link --}}
                <li>
                    @if ($paginator->hasMorePages())
                        <a href="{{ $paginator->nextPageUrl() }}" rel="next" class="page-next">
                            <i class="fa-solid fa-angle-right"></i>
                        </a>
                    @else
                        <span class="page-next disabled">
                            <i class="fa-solid fa-angle-right"></i>
                        </span>
                    @endif
                </li>

                {{-- Last Page Link --}}
                <li>
                    @if ($paginator->hasMorePages())
                        <a href="{{ $paginator->url($paginator->lastPage()) }}" class="page-next">
                            <i class="fa-solid fa-angles-right"></i>
                        </a>
                    @else
                        <span class="page-next disabled">
                            <i class="fa-solid fa-angles-right"></i>
                        </span>
                    @endif
                </li>
            </ul>
        </nav>
    </div>
    <!-- Pagination end -->
@endif
