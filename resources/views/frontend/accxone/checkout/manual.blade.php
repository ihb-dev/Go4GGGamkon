<div class="instructions-box">
    <h3 class="title">{{ __('Instructions') }}</h3>
    <div class="frontend-editor-data">
        {!! $paymentDetails !!}
    </div>
</div>

<div class="row gy-3">
    @foreach (json_decode($fieldOptions, true) as $key => $field)
        @php
            $fieldName = $field['name'] ?? 'field_' . $key;
            $fieldId = 'manual_data_' . preg_replace('/[^a-zA-Z0-9_\-]/', '_', $fieldName) . '_' . $key;
            $isRequired = ($field['validation'] ?? '') === 'required';
        @endphp

        <div class="col-xl-12">
            @if (($field['type'] ?? 'text') == 'file')
                <div class="td-form-group">
                    <label class="input-label" for="{{ $fieldId }}">{{ $fieldName }}
                        @if ($isRequired)
                            <span>*</span>
                        @endif
                    </label>
                    <div class="input-field">
                        <div class="upload-thumb">
                            <div for="{{ $fieldId }}" class="upload-thumb-inner">
                                <input type="file" class="file-upload-input" id="{{ $fieldId }}"
                                    name="manual_data[{{ $fieldName }}]"
                                    accept=".jpeg,.jpg,.png,.gif,.pdf,.doc,.docx"
                                    @if ($isRequired) required @endif hidden />
                                <div class="upload-thumb-img" data-preview-for="{{ $fieldId }}">
                                    <!-- Preview images will appear here -->
                                </div>
                                <div class="upload-thumb-content">
                                    <h6>
                                        <a href="#" class="attach-file"
                                            data-target-input="{{ $fieldId }}">{{ __('Attach File') }}</a>
                                        {{ __('Or Drag & Drop') }}
                                    </h6>
                                    <p>{{ __('JPEG/PNG/PDF/Docs file') }}</p>
                                </div>
                            </div>
                        </div>
                    </div>
                    <p class="feedback-invalid d-none">{{ __('This field is required') }}</p>
                </div>
            @elseif(($field['type'] ?? '') == 'textarea')
                <div class="td-form-group">
                    <label class="input-label" for="{{ $fieldId }}">{{ $fieldName }}
                        @if ($isRequired)
                            <span>*</span>
                        @endif
                    </label>
                    <div class="input-field">
                        <textarea id="{{ $fieldId }}" name="manual_data[{{ $fieldName }}]" rows="4"
                            placeholder="{{ __('Write your reason...') }}" @if ($isRequired) required @endif></textarea>
                    </div>
                    <p class="feedback-invalid d-none">{{ __('This field is required') }}</p>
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
                            name="manual_data[{{ $fieldName }}]"
                            @if ($isRequired) required @endif />
                    </div>
                    <p class="feedback-invalid d-none">{{ __('This field is required') }}</p>
                </div>
            @endif
        </div>
    @endforeach
</div>

<script>
    // Lightweight preview for file fields (images only). Safe to include inline in this partial.
</script>
