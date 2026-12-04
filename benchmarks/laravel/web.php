<?php

use App\Models\User;
use Illuminate\Support\Facades\Route;

// The same two endpoints as the COBOL app. Two lines. Disappointing.
Route::get('/users/{id}', fn (string $id) => view('users.show', ['user' => User::findOrFail($id)]));
Route::get('/api/users/{id}', fn (string $id) => ['data' => User::findOrFail($id)]);
