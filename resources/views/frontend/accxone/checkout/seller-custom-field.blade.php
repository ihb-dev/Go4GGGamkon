@push('css')
    <link rel="stylesheet" href="{{ themeAsset('css/flatpickr.min.css', 'default') }}">
    <link rel="stylesheet" href="{{ themeAsset('css/flat-picker-color-select.css', 'default') }}">
@endpush

<div class="row gy-3">
    @foreach ($listing->custom_fields['name'] as $index => $fieldName)
        @php
            $customField = $listing->custom_fields;
            $fieldType = $customField['type'][$index];
            $fieldValidation = $customField['validation'][$index];
            $isRequired = $fieldValidation === 'required' ? true : false;
            $fieldId = 'custom_field_' . preg_replace('/[^a-zA-Z0-9_\-]/', '_', $fieldName) . '_' . $index;
        @endphp

        <div class="col-xl-12">
            @if ($fieldType === 'file')
                <div class="td-form-group">
                    <label class="input-label" >{{ $fieldName }}
                        @if ($isRequired)
                            <span>*</span>
                        @endif
                    </label>
                    <div class="input-field">
                        <div class="upload-thumb">
                            <div for="{{ $fieldId }}" class="upload-thumb-inner">
                                <input type="file" class="file-upload-input" id="{{ $fieldId }}"
                                    name="custom_fields[{{ $fieldName }}]"
                                    accept=".jpeg,.jpg,.png,.gif,.pdf,.doc,.docx"
                                    @if ($isRequired) required @endif hidden />
                                <div class="upload-thumb-img" data-preview-for="{{ $fieldId }}">
                                </div>
                                <div class="upload-thumb-content">
                                    <h6>
                                        <a href="#" class="attach-file"
                                            data-target-input="{{ $fieldId }}">{{ __('Attach File') }}</a>
                                        {{ __('Or Drag & Drop') }}
                                    </h6>
                                    <p>{{ __('JPEG/PNG/PDF/Docs file') }}
                                    </p>
                                </div>
                            </div>
                        </div>
                    </div>
                    <p class="feedback-invalid d-none">
                        {{ __('This field is required') }}</p>
                </div>
            @elseif ($fieldType === 'textarea')
                <div class="td-form-group">
                    <label class="input-label" for="{{ $fieldId }}">{{ $fieldName }}
                        @if ($isRequired)
                            <span>*</span>
                        @endif
                    </label>
                    <div class="input-field">
                        <textarea id="{{ $fieldId }}" name="custom_fields[{{ $fieldName }}]" rows="4"
                            placeholder="{{ __('Write here...') }}" @if ($isRequired) required @endif></textarea>
                    </div>
                    <p class="feedback-invalid d-none">
                        {{ __('This field is required') }}</p>
                </div>
            @elseif ($fieldType === 'date')
                <div class="td-form-group">
                    <label class="input-label" for="{{ $fieldId }}">{{ $fieldName }}
                        @if ($isRequired)
                            <span>*</span>
                        @endif
                    </label>
                    <div class="input-field">
                        <input type="date" class="form-control" id="{{ $fieldId }}"
                            name="custom_fields[{{ $fieldName }}]"
                            @if ($isRequired) required @endif />
                    </div>
                    <p class="feedback-invalid d-none">
                        {{ __('This field is required') }}</p>
                </div>
            @else
                <div class="td-form-group">
                    <label class="input-label" for="{{ $fieldId }}">{{ $fieldName }}
                        @if ($isRequired)
                            <span>*</span>
                        @endif
                    </label>
                    <div class="input-field">
                        <input type="text" class="form-control" id="{{ $fieldId }}"
                            name="custom_fields[{{ $fieldName }}]"
                            @if ($isRequired) required @endif />
                    </div>
                    <p class="feedback-invalid d-none">
                        {{ __('This field is required') }}</p>
                </div>
            @endif
        </div>
    @endforeach
</div>
@push('js')
    <script src="{{ themeAsset('js/flatpickr.js', 'default') }}"></script>
    <script>
        $('[type="date"]').flatpickr({
            monthSelectorType: 'static'
        });
    </script>
@endpush
