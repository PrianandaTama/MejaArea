<?php

namespace Database\Seeders;

use App\Models\User;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;

class AdminSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $users = [
            [
                'name' => 'Administrator',
                'username' => 'admin',
                'email' => 'admin@gmail.com',
                'password' => Hash::make('admin12345'),
                'role' => 'admin',
            ],
            [
                'name' => 'Kasir Rasa Kita',
                'username' => 'kasir',
                'email' => 'kasir@gmail.com',
                'password' => Hash::make('kasir12345'),
                'role' => 'kasir',
            ],
            [
                'name' => 'Petugas Meja',
                'username' => 'petugas',
                'email' => 'petugas@gmail.com',
                'password' => Hash::make('petugas12345'),
                'role' => 'petugas',
            ],
            [
                'name' => 'Staff Gudang',
                'username' => 'staff',
                'email' => 'staff@gmail.com',
                'password' => Hash::make('staff12345'),
                'role' => 'staff',
            ],
        ];

        foreach ($users as $user) {
            User::updateOrCreate(
                ['email' => $user['email']],
                $user
            );
        }
    }
}
