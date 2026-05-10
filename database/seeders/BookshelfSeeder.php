<?php

namespace Database\Seeders;

use App\Models\Bookshelf;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class BookshelfSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $bookshelves = [
            ['code' => 'BS01', 'name' => 'Novel'],
            ['code' => 'BS02', 'name' => 'Komik'],
            ['code' => 'BS03', 'name' => 'Pendidikan'],
            ['code' => 'BS04', 'name' => 'Agama'],
            ['code' => 'BS05', 'name' => 'Teknologi'],
            ['code' => 'BS06', 'name' => 'Sejarah'],
            ['code' => 'BS07', 'name' => 'Biografi'],
            ['code' => 'BS08', 'name' => 'Filsafat'],
            ['code' => 'BS09', 'name' => 'Psikologi'],
            ['code' => 'BS10', 'name' => 'Kesehatan'],
        ];

        foreach ($bookshelves as $bookshelf) {
            Bookshelf::create($bookshelf);
        }

        // Create additional bookshelves using factory (10 more)
        // Comment this line first if factory not ready
        // Bookshelf::factory(10)->create();
    }
}