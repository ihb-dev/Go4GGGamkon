@extends('backend.layouts.app')
@section('title')
    {{ __('Best Selling Product Section') }}
@endsection
@section('content')
    <div class="main-content">
        <div class="page-title">
            <div class="container-fluid">
                <div class="row justify-content-center">
                    <div class="col-xl-12">
                        <div class="title-content">
                            <h2 class="title">{{ __('Best Selling Category') }}</h2>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div class="container-fluid">
            <div class="site-tab-bars">
                <ul class="nav nav-pills" id="pills-tab" role="tablist">
                    @foreach ($languages as $language)
                        <li class="nav-item" role="presentation">
                            <a href="" class="nav-link  {{ $loop->index == 0 ? 'active' : '' }}"
                                id="pills-informations-tab" data-bs-toggle="pill" data-bs-target="#{{ $language->locale }}"
                                type="button" role="tab" aria-controls="pills-informations" aria-selected="true"><i
                                    data-lucide="languages"></i>{{ $language->name }}</a>
                        </li>
                    @endforeach


                </ul>
            </div>

            <div class="tab-content" id="pills-tabContent">
                @php
                    $categories = \App\Models\Category::isCategory()->active()->get();
                @endphp
                @foreach ($groupData as $key => $value)
                    @php
                        $data = new Illuminate\Support\Fluent($value);
                    @endphp

                    <div class="tab-pane fade {{ $loop->index == 0 ? 'show active' : '' }}" id="{{ $key }}"
                        role="tabpanel" aria-labelledby="pills-informations-tab">
                        <div class="site-card">
                            <div class="site-card-header">
                                <h3 class="title">{{ __('Contents') }}</h3>
                            </div>
                            <div class="site-card-body">
                                <form action="{{ route('admin.page.section.section.update') }}" method="post"
                                    enctype="multipart/form-data">
                                    @csrf
                                    <input type="hidden" name="section_code" value="best-selling-category">
                                    <input type="hidden" name="section_locale" value="{{ $key }}">
                                    @if ($key == 'en')
                                        <div class="site-input-groups row">
                                            <label for=""
                                                class="col-sm-3 col-label pt-0">{{ __('Section Visibility') }}<i
                                                    data-lucide="info" data-bs-toggle="tooltip" title=""
                                                    data-bs-original-title="Manage Section Visibility"></i></label>
                                            <div class="col-sm-3">
                                                <div class="site-input-groups">
                                                    <div class="switch-field">
                                                        <input type="radio" id="active" name="status"
                                                            @if ($status) checked @endif
                                                            value="1" />
                                                        <label for="active">{{ __('Show') }}</label>
                                                        <input type="radio" id="deactivate" name="status"
                                                            @if (!$status) checked @endif
                                                            value="0" />
                                                        <label for="deactivate">{{ __('Hide') }}</label>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    @endif
                                    <div class="site-input-groups row">
                                        <label for="" class="col-sm-3 col-label">{{ __('Title') }}</label>
                                        <div class="col-sm-9">
                                            <input type="text" name="title" class="box-input"
                                                value="{{ $data->title }}">
                                        </div>
                                    </div>
                                    <div class="site-input-groups row">
                                        <label for=""
                                            class="col-sm-3 col-label">{{ __('Select Category') }}</label>
                                        <div class="col-sm-9">
                                            <select name="category_id[]" class="form-select trending-category-select"
                                                multiple>
                                                <option disabled value="">{{ __('Select Category') }}</option>
                                                @foreach ($categories as $category)
                                                    <option value="{{ $category->id }}" @selected(in_array($category->id, json_decode($data->category_id) ?? []))>
                                                        {{ $category->name }}</option>
                                                @endforeach
                                            </select>
                                        </div>
                                    </div>


                                    <div class="row">
                                        <div class="offset-sm-3 col-sm-9">
                                            <button type="submit"
                                                class="site-btn-sm primary-btn w-100">{{ __('Save Changes') }}</button>
                                        </div>
                                    </div>
                                </form>
                            </div>
                        </div>
                    </div>
                @endforeach
            </div>
            <div class="section-design-nb">
                <strong>NB:</strong>{{ __('All Listing items will come from') }} <a
                    href="{{ route('admin.listing.index') }}">{{ __('Listing') }}</a>
                {{ __('page') }}
            </div>
        </div>
    </div>
@endsection
@section('script')
    @include('backend.page.section.include.__section_image_remove')
    <script>
        var selector = new Choices('.trending-category-select', {
            removeItemButton: true,
            maxItemCount: 1
        });
    </script>
@endsection
