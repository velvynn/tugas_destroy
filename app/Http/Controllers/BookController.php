<?php

namespace App\Http\Controllers;

use App\Models\Book;
use App\Models\Bookshelf;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;

class BookController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        $data['books'] = Book::all();
        return view('books.index', $data);
    }

    /**
     * Show the form for creating a new resource.
     */
    public function create()
    {
        $data['bookshelves'] = Bookshelf::pluck('name', 'id');
        return view('books.create', $data);
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        $validated = $request->validate([
            'title' => 'required|max:255',
            'author' => 'required|max:255',
            'year' => 'required|integer|digits:4|min:1900|max:'.(date('Y')),
            'publisher' => 'required|max:255',
            'city' => 'required|max:255',
            'cover' => 'required|image|mimes:jpeg,png,jpg,gif|max:2048',
            'bookshelf_id' => 'required|exists:bookshelves,id',
        ]);

        if($request->hasFile('cover'))
        {
            $path = $request->file('cover')->storeAs(
                'cover_buku/',
                'cover_buku_'.time(). '.' . $request->file('cover')->extension(),
                'public'
            );
            $validated['cover'] = basename($path);
        }

        Book::create($validated);

        $notification = array(
            'message' => 'Data Berhasil disimpan',
            'alert-type' => 'success'
        );

        if($request->save)
        {
            return redirect()->route('book.index')->with($notification);
        }
        
        return redirect()->route('book.index')->with($notification);
    }

    /**
     * Display the specified resource.
     */
    public function show(string $id)
    {
        $book = Book::findOrFail($id);
        return view('books.show', compact('book'));
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(string $id)
    {
        $data['book'] = Book::findOrFail($id);
        $data['bookshelves'] = Bookshelf::pluck('name', 'id');
        return view('books.update', $data);
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, string $id)
    {
        $validated = $request->validate([
            'title' => 'required|max:255',
            'author' => 'required|max:255',
            'year' => 'required|integer|digits:4|min:1900|max:'.(date('Y')),
            'publisher' => 'required|max:255',
            'city' => 'required|max:255',
            'cover' => 'nullable|image|mimes:jpeg,png,jpg,gif|max:2048', // Changed to nullable
            'bookshelf_id' => 'required|exists:bookshelves,id',
        ]);

        $book = Book::findOrFail($id);
        
        if($request->hasFile('cover'))
        {
            // Delete old cover if exists
            if($book->cover != null && Storage::disk('public')->exists('cover_buku/'. $book->cover))
            {
                Storage::disk('public')->delete('cover_buku/'. $book->cover);
            }
            
            $path = $request->file('cover')->storeAs(
                'cover_buku/',
                'cover_buku_'.time(). '.' . $request->file('cover')->extension(),
                'public'
            );
            $validated['cover'] = basename($path);
        }

        $book->update($validated);

        $notification = array(
            'message' => 'Data Berhasil diupdate',
            'alert-type' => 'success'
        );

        return redirect()->route('book.index')->with($notification);
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(string $id)
    {
        try {
            $book = Book::findOrFail($id);
            
            // Delete cover file if exists
            if($book->cover != null && Storage::disk('public')->exists('cover_buku/'. $book->cover))
            {
                Storage::disk('public')->delete('cover_buku/'. $book->cover);
            }
            
            $book->delete();
            
            $notification = array(
                'message' => 'Data Berhasil dihapus',
                'alert-type' => 'success'
            );
            
            return redirect()->route('book.index')->with($notification);
            
        } catch (\Exception $e) {
            $notification = array(
                'message' => 'Gagal menghapus data: ' . $e->getMessage(),
                'alert-type' => 'error'
            );
            
            return redirect()->route('book.index')->with($notification);
        }
    }
}