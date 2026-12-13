<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\AuthController;
use App\Http\Controllers\MejaController;
use App\Http\Controllers\MenuController;
use App\Http\Controllers\PegawaiController;
use App\Http\Controllers\SupplierController;

// LOGIN: hanya untuk pengunjung yang belum login
Route::middleware('guest')->group(function () {
    Route::get('/login', [AuthController::class, 'showLoginForm'])
        ->name('login');

    Route::post('/login', [AuthController::class, 'login']);
});

// BERANDA: bisa diakses semua orang
Route::get('/', [MenuController::class, 'beranda'])
    ->name('beranda');

// ROUTE KHUSUS PENGGUNA YANG SUDAH LOGIN
Route::middleware('auth')->group(function () {

    Route::get('/dashboard', function () {
        return redirect()->route('beranda');
    })->name('dashboard');

    Route::post('/logout', [AuthController::class, 'logout'])
        ->name('logout');

    /*
    |----------------------------------------------------------------------
    | MODUL MENU (Muhammad Rizky)
    |----------------------------------------------------------------------
    */
    Route::middleware('role:admin,kasir')->group(function () {
        Route::get('/menu', [MenuController::class, 'index'])->name('menu.index');
        Route::get('/menu/tambah', [MenuController::class, 'create'])->name('menu.create');
        Route::post('/menu/simpan', [MenuController::class, 'store'])->name('menu.store');
        Route::get('/menu/{id}/edit', [MenuController::class, 'edit'])->whereNumber('id')->name('menu.edit');
        Route::put('/menu/{id}', [MenuController::class, 'update'])->whereNumber('id')->name('menu.update');
    });

    Route::middleware('role:admin')->group(function () {
        Route::delete('/menu/{id}', [MenuController::class, 'destroy'])->whereNumber('id')->name('menu.destroy');
    });

    /*
    |----------------------------------------------------------------------
    | MODUL STAFF & PEGAWAI (Haikal Hadamean Siregar)
    |----------------------------------------------------------------------
    */
    Route::get('/pegawai', [PegawaiController::class, 'index'])->name('pegawai.index');
    Route::get('/pegawai/create', [PegawaiController::class, 'create'])->name('pegawai.create');
    Route::post('/pegawai', [PegawaiController::class, 'store'])->name('pegawai.store');
    Route::get('/pegawai/{pegawai}/edit', [PegawaiController::class, 'edit'])->name('pegawai.edit');
    Route::put('/pegawai/{pegawai}', [PegawaiController::class, 'update'])->name('pegawai.update');

    Route::middleware('role:admin')->group(function () {
        Route::delete('/pegawai/{pegawai}', [PegawaiController::class, 'destroy'])->name('pegawai.destroy');
    });

    /*
    |----------------------------------------------------------------------
    | MODUL MASTER MEJA & AREA (I Made Priananda Pratama)
    |----------------------------------------------------------------------
    */
    Route::middleware('role:admin,petugas')->group(function () {
        Route::get('/meja', [MejaController::class, 'index'])->name('meja.index');
        Route::get('/meja/create', [MejaController::class, 'create'])->name('meja.create');
        Route::post('/meja', [MejaController::class, 'store'])->name('meja.store');
        Route::get('/meja/{id}/edit', [MejaController::class, 'edit'])->name('meja.edit');
        Route::put('/meja/{id}', [MejaController::class, 'update'])->name('meja.update');
    });

    Route::middleware('role:admin')->group(function () {
        Route::delete('/meja/{id}', [MejaController::class, 'destroy'])->name('meja.destroy');
    });

    /*
    |----------------------------------------------------------------------
    | MODUL SUPPLIER BAHAN BAKU (Nadiya Laela Shobrina)
    | (hapus dibatasi admin di dalam SupplierController::destroy)
    |----------------------------------------------------------------------
    */
    Route::resource('supplier', SupplierController::class)->except(['show']);
});

// Endpoint API untuk praktikum deployment
Route::get('/api/BukuMenu', function () {
    return \Illuminate\Support\Facades\DB::table('menu')->get();
});

// Endpoint API untuk praktikum deployment
Route::get('/api/meja', function () {
    return \App\Models\Meja::all();
});
