<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\AuthController;
use App\Http\Controllers\CourseController;
use App\Http\Controllers\GradeController;
use App\Http\Controllers\AnnouncementController;

Route::post('/login', [AuthController::class, 'login']);
Route::middleware('auth.basic')->group(function () {
    Route::get('/me', [AuthController::class, 'me']);
    Route::get('/courses', [CourseController::class, 'index']);
    Route::get('/grades', [GradeController::class, 'index']);
    Route::get('/announcements', [AnnouncementController::class, 'index']);
    Route::post('/grades', [GradeController::class, 'store']); // prof
    Route::post('/announcements', [AnnouncementController::class, 'store']); // admin/prof
});