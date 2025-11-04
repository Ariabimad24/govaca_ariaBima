<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Place;

class PlaceController extends Controller
{
    // TMABAH WISATA (admin)
    public function store(Request $request){
        $validated = $request->validate([
            'city_id' => 'required|exists:cities,id',
            'name' => 'required|string|max:255',
            'description' => 'nullable|string',
            'image_url' => 'nullable|string',
            'latitude' => 'nullable|numeric',
            'longitude' => 'nullable|numeric',
        ]);

        $place = Place::create($validated);

        return response()->json([
            'message' => 'Tempat wisata berhasil ditambahkan!',
            'data' => $place
        ]);
    }

    // TAMPILKAN DETAIL PLACE ATAU WISATA YG DIPILIH
    public function show($id)
    {
        $place = Place::with('city')->find($id);

        if (!$place) {
            return response()->json(['message' => 'Tempat wisata tidak ditemukan'], 404);
        }

        return response()->json($place);
    }
}
