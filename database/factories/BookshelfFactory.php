<?php

namespace Database\Factories;

use Illuminate\Database\Eloquent\Factories\Factory;

/**
 * @extends \Illuminate\Database\Eloquent\Factories\Factory<\App\Models\Bookshelf>
 */
class BookshelfFactory extends Factory
{
    /**
     * Define the model's default state.
     *
     * @return array<string, mixed>
     */
    public function definition(): array
    {
        $categories = [
            'Novel', 'Komik', 'Pendidikan', 'Agama', 'Teknologi',
            'Sejarah', 'Biografi', 'Filsafat', 'Psikologi', 'Kesehatan',
            'Olahraga', 'Seni', 'Musik', 'Politik', 'Ekonomi',
            'Sains', 'Matematika', 'Bahasa', 'Hukum', 'Kedokteran'
        ];

        return [
            'code' => $this->faker->unique()->bothify('BS##'),
            'name' => $this->faker->unique()->randomElement($categories),
        ];
    }
}