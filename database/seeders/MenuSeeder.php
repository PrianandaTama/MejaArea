<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;

class MenuSeeder extends Seeder
{
    public function run(): void
    {
        if (DB::table('menu')->count() === 0) {
            DB::table('menu')->insert([
                [
                    'nama_menu' => 'Nasi Goreng Spesial',
                    'kategori' => 'Makanan',
                    'deskripsi' => 'Nasi goreng bumbu rempah dengan ayam suwir, telur mata sapi, dan kerupuk.',
                    'harga' => 28000,
                ],
                [
                    'nama_menu' => 'Es Kopi Susu Gula Aren',
                    'kategori' => 'Minuman',
                    'deskripsi' => 'Perpaduan espresso house blend, susu segar, dan gula aren organik.',
                    'harga' => 22000,
                ],
                [
                    'nama_menu' => 'Pudding Cokelat Vla',
                    'kategori' => 'Dessert',
                    'deskripsi' => 'Pudding cokelat lembut disajikan dengan saus vla vanila dingin.',
                    'harga' => 18000,
                ],
            ]);
        }
    }
}
