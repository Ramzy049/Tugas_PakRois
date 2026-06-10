<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('kunjungan_pasien', function (Blueprint $table) {
            $table->id();
            $table->string('nama_pasien', 100);
            $table->enum('status', ['Mahasiswa', 'Dosen', 'Umum']);
            $table->date('tanggal_kunjungan');
            $table->text('keluhan_utama');
            $table->text('tindakan_obat');
            $table->timestamps();
            // BELUM ada nama_dokter atau dokter_id, nanti akan diupdate
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('kunjungan_pasien');
    }
};