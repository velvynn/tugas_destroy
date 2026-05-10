<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Book</title>
    @vite(['resources/css/app.css', 'resources/js/app.js'])
</head>
<body class="bg-gray-100 dark:bg-gray-900">
    <div class="min-h-screen flex items-center justify-center px-4">
        <div class="w-full max-w-2xl bg-white dark:bg-gray-800 shadow-md rounded-lg p-6">
            <h2 class="font-semibold text-xl text-gray-800 dark:text-gray-200 leading-tight">
                {{ __('Edit Book') }}
            </h2>
            <form method="post" action="{{ route('book.update', $book->id) }}" enctype="multipart/form-data" class="mt-6 space-y-6">
                @csrf
                @method('patch')
                <div class="max-w-xl">
                    <x-input-label for="title" value="Judul"/>
                    <x-text-input id="title" type="text" name="title" class="mt-1 block w-full" value="{{ old('title', $book->title) }}" required/>
                    <x-input-error class="mt-2" :messages="$errors->get('title')" />
                </div>
    
                <div class="max-w-xl">
                    <x-input-label for="author" value="Penulis"/>
                    <x-text-input id="author" type="text" name="author" class="mt-1 block w-full" value="{{ old('author', $book->author) }}" required/>
                    <x-input-error class="mt-2" :messages="$errors->get('author')" />
                </div>
    
                <div class="max-w-xl">
                    <x-input-label for="year" value="Tahun Terbit"/>
                    <x-text-input id="year" type="number" name="year" class="mt-1 block w-full" value="{{ old('year', $book->year) }}" required/>
                    <x-input-error class="mt-2" :messages="$errors->get('year')" />
                </div>
    
                <div class="max-w-xl">
                    <x-input-label for="publisher" value="Penerbit"/>
                    <x-text-input id="publisher" type="text" name="publisher" class="mt-1 block w-full" value="{{ old('publisher', $book->publisher) }}" required/>
                    <x-input-error class="mt-2" :messages="$errors->get('publisher')" />
                </div>
    
                <div class="max-w-xl">
                    <x-input-label for="city" value="Kota Terbit"/>
                    <x-text-input id="city" type="text" name="city" class="mt-1 block w-full" value="{{ old('city', $book->city) }}" required/>
                    <x-input-error class="mt-2" :messages="$errors->get('city')" />
                </div>
                
                <div class="max-w-xl">
                    <x-input-label for="bookshelf" value="Kategori Rak Buku"/>
                    <x-select-input id="bookshelf" name="bookshelf_id" class="mt-1 block w-full" required>
                        <option value="">Open this select menu</option>
                        @foreach($bookshelves as $key => $value)
                            <option value="{{ $key }}" {{ old('bookshelf_id', $book->bookshelf_id) == $key ? 'selected' : '' }}>
                                {{ $value }}
                            </option>
                        @endforeach
                    </x-select-input>
                </div>

                <div class="max-w-xl">
                    <x-input-label for="current_cover" value="Sampul Saat Ini"/>
                    @if($book->cover)
                        <img src="{{ asset('storage/cover_buku/'. $book->cover) }}" alt="cover" width="150px" class="mt-2 rounded shadow">
                    @else
                        <p class="mt-2 text-gray-500">Tidak ada sampul</p>
                    @endif
                </div>
    
                <div class="max-w-xl">
                    <x-input-label for="cover" value="Ganti Sampul (Opsional)"/>
                    <x-file-input id="cover" name="cover" class="mt-1 block w-full"/>
                    <p class="text-xs text-gray-500 mt-1">Kosongkan jika tidak ingin mengganti sampul</p>
                    <x-input-error class="mt-2" :messages="$errors->get('cover')" />
                </div>
                                    
                <div class="flex gap-2">
                    <x-secondary-button tag="a" href="{{ route('book.index') }}">Cancel</x-secondary-button>
                    <x-primary-button type="submit">Update</x-primary-button>
                </div>
            </form>
        </div>
    </div>
</body>
</html>