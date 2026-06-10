@extends('layouts.app')

@section('title', 'Tambah Kunjungan')

@section('content')
    <h2>Tambah Data Kunjungan</h2>

    @if ($errors->any())
        <div class="alert alert-danger">
            <ul>
                @foreach ($errors->all() as $error)
                    <li>{{ $error }}</li>
                @endforeach
            </ul>
        </div>
    @endif

    <form action="{{ route('kunjungan.store') }}" method="POST" enctype="multipart/form-data">
        @csrf
        <div class="mb-3">
            <label for="nama_pasien" class="form-label">Nama Pasien</label>
            <input type="text" class="form-control" id="nama_pasien" name="nama_pasien" value="{{ old('nama_pasien') }}" required>
        </div>

        <div class="mb-3">
            <label for="status" class="form-label">Status</label>
            <select class="form-control" id="status" name="status" required>
                <option value="">Pilih Status</option>
                <option value="Mahasiswa" {{ old('status') == 'Mahasiswa' ? 'selected' : '' }}>Mahasiswa</option>
                <option value="Dosen" {{ old('status') == 'Dosen' ? 'selected' : '' }}>Dosen</option>
                <option value="Umum" {{ old('status') == 'Umum' ? 'selected' : '' }}>Umum</option>
            </select>
        </div>

        <div class="mb-3">
            <label for="tanggal_kunjungan" class="form-label">Tanggal Kunjungan</label>
            <input type="date" class="form-control" id="tanggal_kunjungan" name="tanggal_kunjungan" value="{{ old('tanggal_kunjungan') }}" required>
        </div>

        <div class="mb-3">
            <label for="keluhan_utama" class="form-label">Keluhan Utama</label>
            <textarea class="form-control" id="keluhan_utama" name="keluhan_utama" rows="3" required>{{ old('keluhan_utama') }}</textarea>
        </div>

        <div class="mb-3">
            <label for="tindakan_obat" class="form-label">Tindakan/Obat yang Diberikan</label>
            <textarea class="form-control" id="tindakan_obat" name="tindakan_obat" rows="2" required>{{ old('tindakan_obat') }}</textarea>
        </div>
        
        <div class="mb-3">
            <label for="dokter_id" class="form-label">Nama Dokter Pemeriksa</label>
            <select name="dokter_id" id="dokter_id" class="form-control" required>
                <option value="">-- Pilih Dokter --</option>
                @foreach($dokters as $dokter)
                    <option value="{{ $dokter->id }}" {{ old('dokter_id') == $dokter->id ? 'selected' : '' }}>
                            {{ $dokter->nama_dokter }} - {{ $dokter->spesialisasi }} ({{ $dokter->jadwal_jaga }})
                    </option>
                @endforeach
            </select>
        </div>

        <div class="mb-3">
            <label for="dokumen" class="form-label">Upload Resep / Surat Sakit (PDF/Gambar)</label>
            <input type="file" name="dokumen" id="dokumen" class="form-control @error('dokumen') is-invalid @enderror" accept=".pdf,.jpg,.jpeg,.png">
            <small class="text-muted">Format: PDF, JPG, PNG. Maksimal 2MB</small>
            @error('dokumen')
                <div class="invalid-feedback">{{ $message }}</div>
            @enderror
        </div>

        <button type="submit" class="btn btn-primary">Simpan</button>
        <a href="{{ route('kunjungan.index') }}" class="btn btn-secondary">Batal</a>
    </form>
@endsection