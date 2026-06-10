<?php

namespace App\Http\Controllers;

use App\Models\Kunjungan;
use App\Models\Dokter;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;

class KunjunganController extends Controller
{
    // Menampilkan daftar kunjungan (READ)
    public function index()
    {
        $kunjungans = Kunjungan::with('dokter')->oldest()->paginate(10);
        return view('kunjungan.index', compact('kunjungans'));
    }

    // Menampilkan form tambah data (CREATE)
    public function create()
    {
        $dokters = Dokter::all();
        return view('kunjungan.create', compact('dokters'));
    }

    // Menyimpan data baru ke database (CREATE + UPLOAD)
    public function store(Request $request)
    {
        $validated = $request->validate([
            'nama_pasien' => 'required|string|max:255',
            'status' => 'required|in:Mahasiswa,Dosen,Umum',
            'tanggal_kunjungan' => 'required|date',
            'keluhan_utama' => 'required|string',
            'tindakan_obat' => 'required|string',
            'dokter_id' => 'required|exists:dokter,id',
            'dokumen' => 'nullable|file|mimes:pdf,jpg,jpeg,png|max:2048'
        ]);

        // Proses upload file jika ada
        if ($request->hasFile('dokumen')) {
            $path = $request->file('dokumen')->store('dokumen_kunjungan', 'public');
            $validated['dokumen'] = $path;
        }

        Kunjungan::create($validated);

        return redirect()->route('kunjungan.index')
            ->with('success', 'Data kunjungan berhasil ditambahkan!');
    }

    // Menampilkan form edit data (UPDATE)
    public function edit($id)
    {
        $kunjungan = Kunjungan::findOrFail($id);
        $dokters = Dokter::all();
        return view('kunjungan.edit', compact('kunjungan', 'dokters'));
    }

    // Mengupdate data (UPDATE + UPLOAD)
    public function update(Request $request, $id)
    {
        $kunjungan = Kunjungan::findOrFail($id);
        
        $validated = $request->validate([
            'nama_pasien' => 'required|string|max:255',
            'status' => 'required|in:Mahasiswa,Dosen,Umum',
            'tanggal_kunjungan' => 'required|date',
            'keluhan_utama' => 'required|string',
            'tindakan_obat' => 'required|string',
            'dokter_id' => 'required|exists:dokter,id',
            'dokumen' => 'nullable|file|mimes:pdf,jpg,jpeg,png|max:2048'
        ]);

        // Proses upload file jika ada
        if ($request->hasFile('dokumen')) {
            // Hapus file lama jika ada
            if ($kunjungan->dokumen) {
                Storage::disk('public')->delete($kunjungan->dokumen);
            }
            
            $path = $request->file('dokumen')->store('dokumen_kunjungan', 'public');
            $validated['dokumen'] = $path;
        }

        $kunjungan->update($validated);

        return redirect()->route('kunjungan.index')
            ->with('success', 'Data kunjungan berhasil diupdate!');
    }

    // Menghapus data (DELETE) + hapus file juga
    public function destroy($id)
    {
        $kunjungan = Kunjungan::findOrFail($id);
        
        // Hapus file dokumen jika ada
        if ($kunjungan->dokumen) {
            Storage::disk('public')->delete($kunjungan->dokumen);
        }
        
        $kunjungan->delete();

        return redirect()->route('kunjungan.index')
            ->with('success', 'Data kunjungan berhasil dihapus!');
    }
}