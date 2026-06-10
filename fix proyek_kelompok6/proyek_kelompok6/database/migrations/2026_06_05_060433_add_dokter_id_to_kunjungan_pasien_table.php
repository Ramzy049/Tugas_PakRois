<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('kunjungan_pasien', function (Blueprint $table) {
            // Hapus kolom nama_dokter yang lama (jika ada)
            if (Schema::hasColumn('kunjungan_pasien', 'nama_dokter')) {
                $table->dropColumn('nama_dokter');
            }
            
            // Tambah kolom dokter_id
            $table->foreignId('dokter_id')->nullable()->constrained('dokter')->onDelete('set null');
        });
    }

    public function down(): void
    {
        Schema::table('kunjungan_pasien', function (Blueprint $table) {
            $table->dropForeign(['dokter_id']);
            $table->dropColumn('dokter_id');
            $table->string('nama_dokter')->nullable();
        });
    }
};