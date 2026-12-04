<?php

namespace Database\Seeders;

use App\Models\User;
use Illuminate\Database\Seeder;

class DatabaseSeeder extends Seeder
{
    public function run(): void
    {
        $users = [
            ['Grace Hopper', 'grace@example.com'],
            ['Jean Sammet', 'jean@example.com'],
            ['IBMUSER', 'ibmuser@example.com'],
        ];

        foreach ($users as [$name, $email]) {
            User::create(['name' => $name, 'email' => $email, 'password' => 'secret']);
        }
    }
}
