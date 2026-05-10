<?php

namespace Database\Factories;

use App\Models\Bookshelf;
use Illuminate\Database\Eloquent\Factories\Factory;

/**
 * @extends \Illuminate\Database\Eloquent\Factories\Factory<\App\Models\Book>
 */
class BookFactory extends Factory
{
    /**
     * Define the model's default state.
     *
     * @return array<string, mixed>
     */
    public function definition(): array
    {
        // List of sample book data
        $titles = [
            'Bumi Manusia', 'Laskar Pelangi', 'Pulang', 'Cantik Itu Luka', 
            'Perahu Kertas', 'Negeri 5 Menara', 'Ronggeng Dukuh Paruk', 
            'Ayat-Ayat Cinta', 'Dilan 1990', 'Filosofi Kopi', 
            'Madre', 'Rectoverso', 'Hafalan Shalat Delisa', 'Maryamah Karpov',
            'Edensor', 'Sang Pemimpi', '5 cm', 'Koala Kumal', 
            'Pulang-Pergi', 'Orang-Orang Biasa', 'Nova', 'Bidadari-Bidadari Surga'
        ];
        
        $authors = [
            'Pramoedya Ananta Toer', 'Andrea Hirata', 'Leila S. Chudori', 
            'Eka Kurniawan', 'Dee Lestari', 'Ahmad Fuadi', 'Ahmad Tohari',
            'Habiburrahman El Shirazy', 'Pidi Baiq', 'Tere Liye',
            'Raditya Dika', 'Fiersa Besari', 'Boy Candra', 'Sapardi Djoko Damono'
        ];
        
        $publishers = [
            'Gramedia Pustaka Utama', 'Bentang Pustaka', 'Republika', 
            'Pastel Books', 'Penerbit Buku Kompas', 'Mizan', 'Kepustakaan Populer Gramedia'
        ];
        
        $cities = ['Jakarta', 'Bandung', 'Yogyakarta', 'Surabaya', 'Medan', 'Semarang'];

        return [
            'title' => $this->faker->randomElement($titles),
            'author' => $this->faker->randomElement($authors),
            'year' => $this->faker->numberBetween(1950, date('Y')),
            'publisher' => $this->faker->randomElement($publishers),
            'city' => $this->faker->randomElement($cities),
            'cover' => null,
            'bookshelf_id' => Bookshelf::inRandomOrder()->first()->id ?? Bookshelf::factory(),
        ];
    }

    /**
     * Indicate that the book has a cover image.
     */
    public function withCover(): static
    {
        return $this->state(fn (array $attributes) => [
            'cover' => 'default-cover.jpg',
        ]);
    }

    /**
     * Indicate a specific year.
     */
    public function year(int $year): static
    {
        return $this->state(fn (array $attributes) => [
            'year' => $year,
        ]);
    }

    /**
     * Indicate a specific bookshelf.
     */
    public function forBookshelf(int $bookshelfId): static
    {
        return $this->state(fn (array $attributes) => [
            'bookshelf_id' => $bookshelfId,
        ]);
    }
}