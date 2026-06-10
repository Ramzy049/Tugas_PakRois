<?php

namespace Database\Factories;

use App\Models\Kunjungan;
use App\Models\Dokter;
use Illuminate\Database\Eloquent\Factories\Factory;

class KunjunganFactory extends Factory
{
    protected $model = Kunjungan::class;

    public function definition(): array
    {
        return [
            'nama_pasien' => $this->faker->name(),
            'status' => $this->faker->randomElement(['Mahasiswa', 'Dosen', 'Umum']),
            'tanggal_kunjungan' => $this->faker->date(),
            'keluhan_utama' => $this->faker->sentence(5),
            'tindakan_obat' => $this->faker->sentence(4),
            'dokter_id' => Dokter::inRandomOrder()->first()->id ?? 1, // Ambil ID dokter acak
        ];
    }
}