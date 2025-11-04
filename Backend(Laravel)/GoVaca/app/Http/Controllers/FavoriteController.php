<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Favorite;

class FavoriteController extends Controller
{
    // GET SEMUA FAVORITE MILIK USER
    public function index(Request $request)
    {
        $user = $request->user();

        $favorites = Favorite::with('place.city')
            ->where('user_id', $user->id)
            ->get();

        return response()->json($favorites);
    }

    // TAMBAHKAN KE FAVORIT
    public function store(Request $request)
    {
        $data = $request->validate([
        'place_id' => 'required|exists:places,id',
    ]);

    $user = $request->user();

    $exists = Favorite::where('user_id', $user->id)
        ->where('place_id', $data['place_id'])
        ->exists();

    if ($exists) {
        return response()->json(['message' => 'Tempat ini sudah ada di favorit']);
    }

    $favorite = Favorite::create([
        'user_id' => $user->id,
        'place_id' => $data['place_id'],
    ]);

    return response()->json([
        'message' => 'Tempat wisata berhasil ditambahkan ke favorit',
        'data' => $favorite
    ]);
    }

    // HAPUS FAVORIT
    public function destroy($id)
    {
        $favorite = Favorite::find($id);

        if (!$favorite) {
            return response()->json(['message' => 'Data favorit tidak ditemukan'], 404);
        }

        $favorite->delete();
        return response()->json(['message' => 'Tempat dihapus dari favorit']);
    }
}
