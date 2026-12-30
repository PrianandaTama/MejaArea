<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;

class PegawaiSeeder extends Seeder
{
    public function run(): void
    {
        if (DB::table('pegawai')->count() === 0) {
            DB::table('pegawai')->insert([
                [
                    'nama' => 'Budi Santoso',
                    'jabatan' => 'chef',
                    'nomor' => '081311223344',
                ],
                [
                    'nama' => 'Siti Aminah',
                    'jabatan' => 'Waiter',
                    'nomor' => '081355667788',
                ],
                [
                    'nama' => 'Andi Wijaya',
                    'jabatan' => 'Kasir',
                    'nomor' => '081399001122',
                ],
            ]);
        }
    }
}
