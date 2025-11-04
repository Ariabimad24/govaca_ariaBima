<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use Illuminate\Auth\Events\Verified;
use App\Http\Controllers\authController;
use App\Http\Controllers\CityController;
use App\Http\Controllers\PlaceController;
use App\Http\Controllers\FavoriteController;
use App\Models\User;

Route::post('/login', [authController::class,'login']);
Route::post('/register', [authController::class,'register']);

// (admin)
Route::post('/cities',[CityController::class,'store']);
Route::post('/places',[PlaceController::class,'store']);

// VERIFIKASI LINK EMAIL
Route::get('/verify-email/{id}/{hash}', function ($id,$hash){
    $user = User::find($id);

    if(! $user){
        return response()->json(['message' => 'User tidak ditemukan!'],404);
    }

    if(! hash_equals(sha1($user->getEmailForVerification()),$hash)){
        return response()->json(['message' => 'Invalid link verifikasi'],400);
    }

    if ($user->hasVerifiedEmail()){
        return response()->json(['message' => 'Email ini sudah terverifikasi!']);
    }

    $user->markEmailAsVerified();
    event(new Verified($user));

    return response()->json(['message' => 'Verifikasi email berhasil!']);
})->middleware(['signed'])->name('verification.verify');


// KIRIM ULANG LINK VERIFIKASI
Route::middleware('auth:sanctum')->group(function (){
    Route::post('/email/verification-notification', function (Request $request){
        if($request->user()->hasVerifiedEmail()){
            return response()->json([
                'message' => 'Email sudah tervefirikasi!'
            ]);
        }

        $request->user()->sendEmailVerificationNotification();

        return response()->json([
            'message' => 'Link verifikasi email sudah terkirim!'
        ]);
    });
});


// ROUTE UNTUK YG SUDAH ADA TOKEN DAN VERIFIED
Route::middleware(['auth:sanctum','verified'])->group(function (){

    Route::get('/cities', [CityController::class, 'index']);
    Route::get('/cities/{id}', [CityController::class, 'show']);

    Route::get('/places', [PlaceController::class, 'index']);
    Route::get('/places/{id}', [PlaceController::class, 'show']);

    Route::get('/users/{id}/favorites', [FavoriteController::class, 'index']);
    Route::post('/favorites', [FavoriteController::class, 'store']);
    Route::delete('/favorites/{id}', [FavoriteController::class, 'destroy']);

    Route::delete('/logout', [authController::class, 'logout']);
    Route::put('/update', [authController::class,'update']);
});


// ROUTE UNTUK RESPONSE JIKA ADA YG MENGAKSES ROUTE 'VERIFIED'
Route::get('/verify-notice', function (){
return response()->json([
'message' => 'Kamu belum verifikasi akun email, tidak bisa mengakses!'
]);
})->name('verification.notice');
