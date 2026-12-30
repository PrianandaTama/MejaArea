<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;

class MejaSeeder extends Seeder
{
    public function run(): void
    {
        if (DB::table('meja')->count() === 0) {
            DB::table('meja')->insert([
                [
                    'nomor_meja' => 'M01',
                    'kapasitas' => 2,
                    'zona' => 'Indoor',
                    'status' => 'Tersedia',
                ],
                [
                    'nomor_meja' => 'M02',
                    'kapasitas' => 4,
                    'zona' => 'Indoor',
                    'status' => 'Terisi',
                ],
                [
                    'nomor_meja' => 'V01',
                    'kapasitas' => 6,
                    'zona' => 'VIP',
                    'status' => 'Tersedia',
                ],
            ]);
        }
    }
}
