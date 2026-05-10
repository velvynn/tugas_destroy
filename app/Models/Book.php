<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Book extends Model
{
    use HasFactory;

    protected $fillable = [
        'title',
        'author',
        'year',
        'publisher',
        'city',
        'cover',
        'bookshelf_id',
    ];

    public function bookshelf()
    {
        return $this->belongsTo(Bookshelf::class, 'bookshelf_id', 'id');
    }

    /**
     * Get the cover URL attribute.
     */
    public function getCoverUrlAttribute()
    {
        if ($this->cover) {
            return asset('storage/cover_buku/' . $this->cover);
        }
        return asset('images/no-cover.png');
    }
}