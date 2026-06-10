@extends('layouts.app')

@section('title', 'Daftar Kunjungan')

@section('content')
    <div class="d-flex justify-content-between align-items-center mb-3">
        <h2>Log Kunjungan Pasien</h2>
        
        @if(auth()->user()->role == 'admin')
            <a href="{{ route('kunjungan.create') }}" class="btn btn-primary">+ Tambah Kunjungan</a>
        @endif
    </div>

    @if(session('success'))
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            {{ session('success') }}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    @endif

    @if(session('error'))
        <div class="alert alert-danger alert-dismissible fade show" role="alert">
            {{ session('error') }}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    @endif

    <div class="table-responsive">
        <table class="table table-bordered table-striped">
            <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th>Nama Pasien</th>
                    <th>Status</th>
                    <th>Tgl Kunjungan</th>
                    <th>Keluhan</th>
                    <th>Tindakan/Obat</th>
                    <th>Dokter</th>
                    <th>Dokumen</th>
                    <th>Aksi</th>
                </tr>
            </thead>
            <tbody>
                @forelse($kunjungans as $k)
                <tr>
                    <td>{{ $k->id }}</td>
                    <td>{{ $k->nama_pasien }}</td>
                    <td>{{ $k->status }}</td>
                    <td>{{ \Carbon\Carbon::parse($k->tanggal_kunjungan)->format('d/m/Y') }}</td>
                    <td>{{ Str::limit($k->keluhan_utama, 30) }}</td>
                    <td>{{ Str::limit($k->tindakan_obat, 30) }}</td>
                    <td>{{ $k->dokter->nama_dokter ?? 'Tidak ada dokter' }}</td>
                    
                    <!-- KOLOM DOKUMEN -->
                    <td>
                        @if($k->dokumen)
                            <a href="{{ asset('storage/' . $k->dokumen) }}" target="_blank" class="btn btn-sm btn-info">
                                📄 Lihat Dokumen
                            </a>
                        @else
                            <span class="text-muted">Tidak ada</span>
                        @endif
                    </td>
                    
                    <!-- KOLOM AKSI -->
                    <td>
                        @if(auth()->user()->role == 'admin')
                            <a href="{{ route('kunjungan.edit', $k->id) }}" class="btn btn-sm btn-warning">Edit</a>
                            
                            <form action="/kunjungan/{{ $k->id }}" method="POST" style="display:inline-block;" onsubmit="return confirm('Yakin ingin menghapus data pasien {{ $k->nama_pasien }}?')">
                                @csrf
                                @method('DELETE')
                                <button type="submit" class="btn btn-sm btn-danger">Hapus</button>
                            </form>
                        @else
                            <span class="text-muted">Tidak ada akses</span>
                        @endif
                    </td>
                </tr>
                @empty
                <tr>
                    <td colspan="9" class="text-center">Tidak ada data.</td>  <!-- colspan=9 karena ada 9 kolom -->
                </tr>
                @endforelse
            </tbody>
        </table>
    </div>

    <div class="mt-3">
        {{ $kunjungans->links('pagination::bootstrap-5') }}
    </div>
@endsection