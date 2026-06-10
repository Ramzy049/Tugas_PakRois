<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\Dokter;

class DokterSeeder extends Seeder
{
    public function run(): void
    {
        $dokters = [
            [
                'nama_dokter' => 'dr. Andi Prasetyo',
                'spesialisasi' => 'Umum',
                'jadwal_jaga' => 'Senin & Rabu (08:00 - 12:00)'
            ],
            [
                'nama_dokter' => 'dr. Budi Santoso',
                'spesialisasi' => 'Gigi',
                'jadwal_jaga' => 'Selasa & Kamis (09:00 - 13:00)'
            ],
            [
                'nama_dokter' => 'dr. Dewi Lestari',
                'spesialisasi' => 'Anak',
                'jadwal_jaga' => 'Rabu & Jumat (10:00 - 14:00)'
            ],
            [
                'nama_dokter' => 'dr. Siti Aminah',
                'spesialisasi' => 'Kandungan',
                'jadwal_jaga' => 'Senin & Kamis (13:00 - 16:00)'
            ],
            [
                'nama_dokter' => 'dr. Rizki Firmansyah',
                'spesialisasi' => 'Saraf',
                'jadwal_jaga' => 'Selasa & Jumat (08:00 - 11:00)'
            ],
        ];

        foreach ($dokters as $dokter) {
            Dokter::create($dokter);
        }
    }
}