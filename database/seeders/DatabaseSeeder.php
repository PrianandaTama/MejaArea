<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;

class DatabaseSeeder extends Seeder
{
    use WithoutModelEvents;

    public function run(): void
    {
        $this->call([
            AdminSeeder::class,
            MejaSeeder::class,
            SupplierSeeder::class,
            PegawaiSeeder::class,
            MenuSeeder::class,
        ]);
    }
}
