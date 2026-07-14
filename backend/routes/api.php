<?php

use App\Http\Controllers\AuthController;
use App\Http\Controllers\FacebookController;
use App\Http\Controllers\InstagramController;
use App\Http\Controllers\PostController;
use App\Http\Controllers\ReportController;
use App\Http\Controllers\SettingController;
use App\Http\Controllers\UserController;
use App\Http\Middleware\AuthenticateApi;
use App\Http\Middleware\EnsureRole;
use Illuminate\Support\Facades\Route;

Route::post('/login', [AuthController::class, 'login']);
Route::post('/register', [AuthController::class, 'register']);
Route::post('/refresh', [AuthController::class, 'refresh']);
Route::post('/auth/refresh', [AuthController::class, 'refresh']);
Route::post('/forgot-password', [AuthController::class, 'forgotPassword']);
Route::post('/reset-password', [AuthController::class, 'resetPassword']);

Route::middleware([AuthenticateApi::class])->group(function () {
    Route::post('/logout', [AuthController::class, 'logout']);
    Route::post('/auth/logout', [AuthController::class, 'logout']);
    Route::get('/profile', [AuthController::class, 'profile']);
    Route::get('/auth/me', [AuthController::class, 'profile']);
    Route::put('/profile', [AuthController::class, 'updateProfile']);
    Route::put('/change-password', [AuthController::class, 'changePassword']);
    Route::get('/settings', [SettingController::class, 'index']);
    Route::post('/settings', [SettingController::class, 'store']);

    Route::get('/posts', [PostController::class, 'index']);
    Route::post('/posts', [PostController::class, 'store']);
    Route::get('/posts/{post}', [PostController::class, 'show']);
    Route::put('/posts/{post}', [PostController::class, 'update']);
    Route::delete('/posts/{post}', [PostController::class, 'destroy']);

    Route::get('/reports/dashboard', [ReportController::class, 'dashboard']);
    Route::get('/reports/posts', [ReportController::class, 'posts']);
    Route::get('/reports/analytics', [ReportController::class, 'analytics']);

    Route::prefix('analytics')->group(function () {
        Route::get('/', [ReportController::class, 'aggregated']);
        Route::get('/summary', [ReportController::class, 'summary']);
        Route::get('/top-posts', [ReportController::class, 'topPosts']);
    });

    Route::middleware(EnsureRole::class . ':admin')->group(function () {
        Route::get('/users', [UserController::class, 'index']);
        Route::get('/users/{user}', [UserController::class, 'show']);
        Route::post('/users', [UserController::class, 'store']);
        Route::post('/users/{user}/api-key', [UserController::class, 'generateApiKey']);
        Route::patch('/users/{user}/toggle-status', [UserController::class, 'toggleStatus']);
        Route::put('/users/{user}', [UserController::class, 'update']);
        Route::delete('/users/{user}', [UserController::class, 'destroy']);
    });

    Route::prefix('facebook')->group(function () {
        Route::get('/login', [FacebookController::class, 'login']);
        Route::get('/callback', [FacebookController::class, 'callback']);
        Route::get('/redirect', [FacebookController::class, 'redirect']);
        Route::get('/accounts', [FacebookController::class, 'accounts']);
        Route::delete('/{page}', [FacebookController::class, 'destroy']);
        Route::post('/{page}/reconnect', [FacebookController::class, 'reconnect']);
        Route::get('/pages', [FacebookController::class, 'pages']);
        Route::post('/post', [FacebookController::class, 'post']);
        Route::post('/schedule', [FacebookController::class, 'schedule']);
        Route::get('/analytics', [FacebookController::class, 'analytics']);
    });

    Route::prefix('instagram')->group(function () {
        Route::get('/login', [InstagramController::class, 'login']);
        Route::get('/callback', [InstagramController::class, 'callback']);
        Route::get('/accounts', [InstagramController::class, 'accounts']);
        Route::post('/connect', [InstagramController::class, 'connect']);
        Route::delete('/{account}', [InstagramController::class, 'destroy']);
        Route::post('/{account}/reconnect', [InstagramController::class, 'reconnect']);
        Route::post('/post', [InstagramController::class, 'post']);
        Route::post('/schedule', [InstagramController::class, 'schedule']);
        Route::get('/analytics', [InstagramController::class, 'analytics']);
    });
});
