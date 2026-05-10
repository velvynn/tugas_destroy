<?php

namespace Database\Seeders;

use App\Models\User;
use Illuminate\Support\Facades\Hash;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;
use Spatie\Permission\Models\Role;

class UserSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        // Create roles
        Role::firstOrCreate(['name' => 'pustakawan']);
        Role::firstOrCreate(['name' => 'mahasiswa']);

        // Create Pustakawan user
        $pustakawan = User::create([
            'npm' => '001',
            'username' => 'Pustakawan',
            'first_name' => 'Pustakawan',
            'last_name' => 'Satu',
            'email' => 'pustakawan@gmail.com',
            'password' => Hash::make('password123'),
        ]);
        $pustakawan->assignRole('pustakawan');

        // Create Mahasiswa users
        $mahasiswa1 = User::create([
            'npm' => '5520123024',
            'username' => 'Mahasiswa1',
            'first_name' => 'Mahasiswa',
            'last_name' => 'Satu',
            'email' => 'mhs1@gmail.com',
            'password' => Hash::make('password123'),
        ]);
        $mahasiswa1->assignRole('mahasiswa');

        $mahasiswa2 = User::create([
            'npm' => '5520123025',
            'username' => 'Mahasiswa2',
            'first_name' => 'Mahasiswa',
            'last_name' => 'Dua',
            'email' => 'mhs2@gmail.com',
            'password' => Hash::make('password123'),
        ]);
        $mahasiswa2->assignRole('mahasiswa');

        // Create additional users using factory (10 users with mahasiswa role)
        User::factory(10)->mahasiswa()->create();
    }
}