<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('users', function (Blueprint $table) {
            // Menambahkan kolom 'role' dengan nilai default 'user'
            // Nilai yang bisa dipilih hanya 'admin' atau 'user'
            $table->enum('role', ['admin', 'user'])->default('user')->after('email');
        });
    }

    public function down(): void
    {
        Schema::table('users', function (Blueprint $table) {
            // Jika migration di-rollback, hapus kolom role
            $table->dropColumn('role');
        });
    }
};