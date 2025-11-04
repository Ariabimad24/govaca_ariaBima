<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\City;

class CityController extends Controller
{
    // TAMBAH KOTA (admin)
    public function store(Request $request)
    {
        $validated = $request->validate([
            'city_name' => 'required|string',
            'latitude' => 'nullable|numeric',
            'longitude' => 'nullable|numeric',
        ]);

        $city = City::create($validated);

        return response()->json([
            'message' => 'Kota berhasil ditambahkan!',
            'data' => $city
        ]);
    }

    // GET ALL CITY TANPA PLACE
    public function index()
    {
        return response()->json(City::all());
    }

    // GET CITY YG TERPILIH DENGAN PLACE YG TERSEDIA
    public function show($id)
    {
        $city = City::with('places')->find($id);

        if (!$city) {
            return response()->json(['message' => 'Kota tidak ditemukan'], 404);
        }

        return response()->json($city);
    }
}
