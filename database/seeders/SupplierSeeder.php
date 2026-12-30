<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;

class SupplierSeeder extends Seeder
{
    public function run(): void
    {
        if (DB::table('supplier')->count() === 0) {
            DB::table('supplier')->insert([
                [
                    'nama_supplier' => 'CV Segar Nusantara',
                    'alamat' => 'Jl. Pasar Induk No. 12, Bandung',
                    'jenis_pasokan' => 'Sayur & Buah',
                    'nomor_kontak' => '081234567890',
                    'catatan' => 'Pengiriman setiap pagi pukul 06.00',
                ],
                [
                    'nama_supplier' => 'PT Prima Daging',
                    'alamat' => 'Jl. Raya Cibiru No. 45, Bandung',
                    'jenis_pasokan' => 'Daging & Unggas',
                    'nomor_kontak' => '082198765432',
                    'catatan' => 'Kirim dalam kemasan chilled',
                ],
            ]);
        }
    }
}
