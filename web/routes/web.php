<?php

use Illuminate\Support\Facades\Route;

/*
|--------------------------------------------------------------------------
| Web Routes
|--------------------------------------------------------------------------
|
| Here is where you can register web routes for your application. These
| routes are loaded by the RouteServiceProvider within a group which
| contains the "web" middleware group. Now create something great!
|
*/

Route::get('/', function () {
    return redirect()->route('login');
});

Auth::routes();

Route::get('/login', [App\Http\Controllers\Auth\LoginController::class, 'index'])->name('login');
Route::post('/login', [App\Http\Controllers\Auth\LoginController::class, 'postLogin'])->name('postLogin');
Route::post('/logout', [App\Http\Controllers\Auth\LoginController::class, 'postLogout'])->name('postLogout');
Route::get('/home', [App\Http\Controllers\HomeController::class, 'index'])->name('home');
Route::get('/home/haifu_list', [App\Http\Controllers\HaifuButsuController::class, 'index2'])->name('haifu_list');
Route::get('/home/haifu_list/add', [App\Http\Controllers\HaifuButsuController::class, 'haifu_add_index'])->name('haifu_add_index');
Route::get('/home/haifu_list/update/{haifu_id}', [App\Http\Controllers\HaifuButsuController::class, 'haifu_update_index'])->name('haifu_update_index');
Route::post('/home/haifu_list/reg', [App\Http\Controllers\HaifuButsuController::class, 'haifu_reg'])->name('haifu_reg');
Route::post('/home/haifu_list/update', [App\Http\Controllers\HaifuButsuController::class, 'haifu_update'])->name('haifu_update');
Route::post('/home/haifu_list/restore', [App\Http\Controllers\HaifuButsuController::class, 'haifu_restore'])->name('haifu_restore');
Route::post('/home/haifu_list/delete', [App\Http\Controllers\HaifuButsuController::class, 'haifu_delete'])->name('haifu_delete');
Route::get('/home/serial_list/{page?}/{haifu_id?}/{shiten_id?}/{unRegistered?}/{Registered?}/{serial_from?}/{serial_to?}/{name_search?}/{company_search?}', [App\Http\Controllers\HaifuJissekiController::class, 'index2'])->name('serial_list');
Route::get('/home/serial_list/delete', [App\Http\Controllers\HaifuJissekiController::class, 'serial_delete'])->name('serial_delete');