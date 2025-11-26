<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;

/*
|--------------------------------------------------------------------------
| API Routes
|--------------------------------------------------------------------------
|
| Here is where you can register API routes for your application. These
| routes are loaded by the RouteServiceProvider within a group which
| is assigned the "api" middleware group. Enjoy building your API!
|
*/

// Route::middleware('auth:sanctum')->get('/user', function (Request $request) {
//     return $request->user();
// });

Route::group([
    'middleware' => 'auth.apiKey'
], function () {

    Route::get('/', function () {
        return response(['result' => 'success'], 200);
    });
    
    Route::prefix('login')->name('login')->group(function(){
        Route::get('/{shaincd}', 'LoginController@getByShainCD')->name('getByShainCD');
    });

    Route::prefix('haifujisseki')->name('haifujisseki')->group(function(){
        Route::get('/', 'HaifuJissekiController@index')->name('index');
        Route::get('/getbyserial/{haifubutsu_id}/{serial}', 'HaifuJissekiController@getBySerial')->name('getBySerial');
        Route::get('/getbyusercd/{shain_cd}', 'HaifuJissekiController@getByUserCd')->name('getByUserCd');
        Route::post('/scan', 'HaifuJissekiController@scanData')->name('scanData');
        Route::put('/update', 'HaifuJissekiController@updateScanData')->name('updateScanData');
    });

    Route::prefix('haifubutsu')->name('haifubutsu')->group(function(){
        Route::get('/','HaifuButsuController@index')->name('index');
    });
});