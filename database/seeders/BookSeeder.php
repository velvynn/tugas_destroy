<?php

namespace Database\Seeders;

use App\Models\Book;
use App\Models\Bookshelf;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class BookSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        // Get the novel bookshelf ID
        $novelBookshelf = Bookshelf::where('name', 'Novel')->first();
        
        if (!$novelBookshelf) {
            $novelBookshelf = Bookshelf::first();
        }

        // Create sample books
        $books = [
            [
                'title' => 'Bumi Manusia',
                'author' => 'Pramoedya Ananta Toer',
                'year' => 1980,
                'publisher' => 'Hasta Mitra',
                'city' => 'Jakarta',
                'cover' => null,
                'bookshelf_id' => $novelBookshelf->id,
            ],
            [
                'title' => 'Laskar Pelangi',
                'author' => 'Andrea Hirata',
                'year' => 2005,
                'publisher' => 'Bentang Pustaka',
                'city' => 'Yogyakarta',
                'cover' => null,
                'bookshelf_id' => $novelBookshelf->id,
            ],
            [
                'title' => 'Pulang',
                'author' => 'Leila S. Chudori',
                'year' => 2012,
                'publisher' => 'Kepustakaan Populer Gramedia',
                'city' => 'Jakarta',
                'cover' => null,
                'bookshelf_id' => $novelBookshelf->id,
            ],
            [
                'title' => 'Cantik Itu Luka',
                'author' => 'Eka Kurniawan',
                'year' => 2002,
                'publisher' => 'Gramedia Pustaka Utama',
                'city' => 'Jakarta',
                'cover' => null,
                'bookshelf_id' => $novelBookshelf->id,
            ],
            [
                'title' => 'Perahu Kertas',
                'author' => 'Dee Lestari',
                'year' => 2009,
                'publisher' => 'Bentang Pustaka',
                'city' => 'Yogyakarta',
                'cover' => null,
                'bookshelf_id' => $novelBookshelf->id,
            ],
            [
                'title' => 'Negeri 5 Menara',
                'author' => 'Ahmad Fuadi',
                'year' => 2009,
                'publisher' => 'Gramedia Pustaka Utama',
                'city' => 'Jakarta',
                'cover' => null,
                'bookshelf_id' => $novelBookshelf->id,
            ],
            [
                'title' => 'Ronggeng Dukuh Paruk',
                'author' => 'Ahmad Tohari',
                'year' => 1982,
                'publisher' => 'Gramedia Pustaka Utama',
                'city' => 'Jakarta',
                'cover' => null,
                'bookshelf_id' => $novelBookshelf->id,
            ],
            [
                'title' => 'Ayat-Ayat Cinta',
                'author' => 'Habiburrahman El Shirazy',
                'year' => 2004,
                'publisher' => 'Republika',
                'city' => 'Jakarta',
                'cover' => null,
                'bookshelf_id' => $novelBookshelf->id,
            ],
            [
                'title' => 'Dilan 1990',
                'author' => 'Pidi Baiq',
                'year' => 2014,
                'publisher' => 'Pastel Books',
                'city' => 'Bandung',
                'cover' => null,
                'bookshelf_id' => $novelBookshelf->id,
            ],
            [
                'title' => 'Filosofi Kopi',
                'author' => 'Dee Lestari',
                'year' => 2006,
                'publisher' => 'Bentang Pustaka',
                'city' => 'Yogyakarta',
                'cover' => null,
                'bookshelf_id' => $novelBookshelf->id,
            ],
        ];

        foreach ($books as $book) {
            Book::create($book);
        }

        // Comment this line first if factory not ready
        // Book::factory(30)->create();
    }
}