<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Place extends Model
{
    protected $fillable = [
        'city_id',
        'name',
        'description',
        'image_url',
        'latitude',
        'longitude',
    ];

    public function city()
    {
        return $this->belongsTo(City::class);
    }

    public function favorites()
    {
        return $this->hasMany(Favorite::class);
    }
}
