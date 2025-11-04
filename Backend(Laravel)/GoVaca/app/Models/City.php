<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class City extends Model
{
    protected $fillable = [
        'city_name',
        'latitude',
        'longitude',
    ];

    public function places()
    {
        return $this->hasMany(Place::class);
    }
}
