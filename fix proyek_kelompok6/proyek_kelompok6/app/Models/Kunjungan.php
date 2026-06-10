<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Kunjungan extends Model
{
    use HasFactory;

    protected $table = 'kunjungan_pasien'; // jika nama tabel berbeda

   protected $fillable = [
        'nama_pasien',
        'status',
        'tanggal_kunjungan',
        'keluhan_utama',
        'tindakan_obat',
        'dokter_id',
        'dokumen'   // <-- TAMBAHKAN INI
    ];

    // Relasi: kunjungan milik satu dokter
    public function dokter()
    {
        return $this->belongsTo(Dokter::class, 'dokter_id');
    }
}