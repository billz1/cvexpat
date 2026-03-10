<?php

use Botble\Member\Models\Member;
use Botble\Slug\Facades\SlugHelper;
use Botble\Theme\Facades\Theme;
use Illuminate\Support\Facades\Route;

Route::group(['namespace' => 'Theme\Flow\Http\Controllers', 'middleware' => ['web', 'core']], function (): void {
    Route::group(apply_filters(BASE_FILTER_GROUP_PUBLIC_ROUTE, []), function (): void {
        Route::get('ajax/get-panel-inner', 'FlowController@ajaxGetPanelInner')
            ->name('theme.ajax-get-panel-inner');
        Route::get(SlugHelper::getPrefix(Member::class, 'author') . '/{slug}')
            ->uses('FlowController@getAuthor')
            ->name('author.show');
    });
});

Theme::routes();
