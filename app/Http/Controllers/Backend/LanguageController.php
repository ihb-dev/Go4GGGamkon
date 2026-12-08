<?php

namespace App\Http\Controllers\Backend;

use App\Http\Controllers\Controller;
use App\Models\LandingContent;
use App\Models\LandingPage;
use App\Models\Language;
use App\Models\Page;
use App\Services\TranslationService;
use Illuminate\Contracts\Foundation\Application;
use Illuminate\Contracts\View\Factory;
use Illuminate\Contracts\View\View;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\App;
use Illuminate\Support\Facades\Artisan;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\File;
use Illuminate\Support\Facades\Validator;

class LanguageController extends Controller
{
    private string $languageFilesPath;

    public function __construct()
    {
        $this->middleware('permission:language-setting');
        $this->languageFilesPath = lang_path();
    }

    public function index(Request $request)
    {
        $perPage = $request->perPage ?? 15;
        $order = $request->order ?? 'asc';
        $search = $request->search ?? null;
        $languages = Language::order($order)
            ->search($search)
            ->paginate($perPage);

        return view('backend.language.index', compact('languages'));
    }

    /**
     * Show the form for creating a new resource.
     *
     * @return Application|Factory|View
     */
    public function create()
    {
        return view('backend.language.create');
    }

    /**
     * Store a newly created resource in storage.
     *
     * @return RedirectResponse
     */
    public function store(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'name' => ['required'],
            'code' => ['required', 'unique:languages,locale'],
        ]);

        if ($validator->fails()) {
            notify()->error($validator->errors()->first(), 'Error');

            return back();
        }

        $input = $request->all();

        $data = [
            'name' => $input['name'],
            'locale' => $input['code'],
            'is_default' => $input['is_default'],
            'is_rtl' => $input['is_rtl'],
            'status' => $input['status'],
        ];

        if ($input['is_default']) {
            DB::table('languages')->update(['is_default' => 0]);
            $data['status'] = 1;
        }

        Artisan::call('translator:add-locale', [
            'locale' => $input['code'],
            'source' => defaultLocale(),
        ]);

        Language::create($data);

        $contents = LandingContent::where('locale', 'en')->get();

        foreach ($contents as $content) {
            $new = $content->replicate();
            $new->locale = $input['code'];
            $new->save();
        }

        $LandingPages = LandingPage::where('locale', 'en')->get();

        foreach ($LandingPages as $page) {
            $new = $page->replicate();
            $new->locale = $input['code'];
            $new->save();
        }

        $pages = Page::where('locale', 'en')->get();

        foreach ($pages as $page) {
            $new = $page->replicate();
            $new->locale = $input['code'];
            $new->save();
        }

        // Copy default php locale files to new locale
        File::copyDirectory(lang_path(defaultLocale()), lang_path($input['code']));

        notify()->success(__('Language added successfully!'));

        return to_route('admin.language.index');
    }

    /**
     * Show the form for editing the specified resource.
     *
     * @return Application|Factory|View
     */
    public function edit(language $language)
    {

        return view('backend.language.edit', compact('language'));
    }

    /**
     * Update the specified resource in storage.
     *
     * @return RedirectResponse
     */
    public function update(Request $request, language $language)
    {
        $validator = Validator::make($request->all(), [
            'name' => ['required'],
            'code' => ['required', 'unique:languages,locale,'.$language->id],
        ]);

        if ($validator->fails()) {
            notify()->error($validator->errors()->first(), 'Error');

            return back();
        }

        $input = $request->all();

        $data = [
            'name' => $input['name'],
            'locale' => $input['code'],
            'is_rtl' => $input['is_rtl'],
            'is_default' => (bool) $input['is_default'],
            'status' => (bool) $input['status'],
        ];

        if ($language->is_default && ! $input['is_default']) {
            notify()->error(__('Please set default language'), 'Error');

            return back();
        }

        if ($input['is_default']) {
            DB::table('languages')->update(['is_default' => 0]);
            $data['status'] = 1;
        }

        /* Existing File name */
        $filePath = "{$this->languageFilesPath}".DIRECTORY_SEPARATOR."{$language->locale}.json";
        /* New File name */
        $newFileName = "{$this->languageFilesPath}".DIRECTORY_SEPARATOR."{$input['code']}.json";
        rename($filePath, $newFileName);

        /* Existing File name */
        $folderPath = "{$this->languageFilesPath}".DIRECTORY_SEPARATOR."{$language->locale}";
        /* New File name */
        $newFolderName = "{$this->languageFilesPath}".DIRECTORY_SEPARATOR."{$input['code']}";
        rename($folderPath, $newFolderName);

        $contents = LandingContent::where('locale', $language->locale)->get();

        foreach ($contents as $content) {
            $new = $content;
            $new->locale = $input['code'];
            $new->save();
        }

        $landingPages = LandingPage::where('locale', $language->locale)->get();

        foreach ($landingPages as $page) {
            $new = $page;
            $new->locale = $input['code'];
            $new->save();
        }

        $pages = Page::where('locale', $language->locale)->get();

        foreach ($pages as $page) {
            $new = $page;
            $new->locale = $input['code'];
            $new->save();
        }

        $language->update($data);

        notify()->success(__('Language updated successfully!'));

        return to_route('admin.language.index');
    }

    /**
     * Remove the specified resource from storage.
     *
     * @return RedirectResponse
     */
    public function destroy(language $language)
    {
        // Delete json & directory
        File::delete("{$this->languageFilesPath}".DIRECTORY_SEPARATOR."{$language->locale}.json");
        File::deleteDirectory("{$this->languageFilesPath}".DIRECTORY_SEPARATOR."$language->locale");

        // Delete landing contents & pages
        LandingPage::where('locale', $language->locale)->delete();
        LandingContent::where('locale', $language->locale)->delete();
        Page::where('locale', $language->locale)->delete();

        $language->delete();

        notify()->success(__('Language deleted successfully!'));

        return to_route('admin.language.index');
    }

    public function languageKeyword(Request $request, $language, TranslationService $translationService)
    {
        $translations = $translationService->paginate($request->locale, $request->integer('perPage', 15), $request->page, $request->search);

        $defaultLocale = app()->getLocale();
        $currentLocale = $request->locale;

        return view('backend.language.keyword', compact('translations', 'defaultLocale', 'currentLocale'));
    }

    public function keywordUpdate(Request $request, TranslationService $translationService)
    {
        $validator = Validator::make($request->all(), [
            'key' => ['required'],
            'value' => ['required'],
            'language' => ['required'],
        ]);

        if ($validator->fails()) {
            notify()->error($validator->errors()->first());

            return back();
        }

        $targetLocale = $request->language;

        $translationService->updateTranslation($targetLocale, $request->key, $request->value);

        notify()->success(__('Keyword updated successfully!'));

        return back();
    }

    public function syncMissing()
    {
        Artisan::call('translator:missing', [
            'locale' => App::currentLocale(),
            '--sync' => true,
        ]);

        notify()->success(__('Missing translation keys synced successfully!'));

        return back();
    }
}
