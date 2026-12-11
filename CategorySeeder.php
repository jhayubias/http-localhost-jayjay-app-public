<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;

class CategorySeeder extends Seeder
{
    public function run(): void
    {
        $categories = ['Salary','Groceries','Utilities','Entertainment','Transport','Healthcare','Other', ];

        foreach ($categories as $name) {
            DB::table('categories')->updateOrInsert(['name' => $name]);
        }
    }
}
