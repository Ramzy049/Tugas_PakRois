<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('kunjungans', function (Blueprint $table) {
            $table->id();
            $table->string('nama_pasien');
            $table->enum('status', ['Mahasiswa', 'Dosen', 'Umum']);
            $table->date('tanggal_kunjungan');
            $table->text('keluhan_utama');
            $table->text('tindakan_obat');
            $table->string('nama_dokter');
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('kunjungans');
    }
};