<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\KunjunganController;

// Halaman beranda
Route::get('/', function () {
    return redirect()->route('kunjungan.index');
});

// ROUTE DASHBOARD (untuk redirect setelah login) - INI PENTING!
Route::get('/dashboard', function () {
    return redirect()->route('kunjungan.index');
})->middleware(['auth'])->name('dashboard');

// Route auth dari Breeze (login, register, logout)
require __DIR__.'/auth.php';

// GROUP ROUTE: WAJIB login dulu
Route::middleware(['auth'])->group(function () {

    // Index (Read) - Bisa diakses siapa saja yang sudah login
    Route::get('/kunjungan', [KunjunganController::class, 'index'])->name('kunjungan.index');

    // GROUP ROUTE: Hanya ADMIN yang bisa akses Create, Edit, Delete
    Route::middleware(['admin'])->group(function () {
        Route::get('/kunjungan/create', [KunjunganController::class, 'create'])->name('kunjungan.create');
        Route::post('/kunjungan', [KunjunganController::class, 'store'])->name('kunjungan.store');
        Route::get('/kunjungan/{id}/edit', [KunjunganController::class, 'edit'])->name('kunjungan.edit');
        Route::put('/kunjungan/{id}', [KunjunganController::class, 'update'])->name('kunjungan.update');
        Route::delete('/kunjungan/{id}', [KunjunganController::class, 'destroy'])->name('kunjungan.destroy');
    });
});