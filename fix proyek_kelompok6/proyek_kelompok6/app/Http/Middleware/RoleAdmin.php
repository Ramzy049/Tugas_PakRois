<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Symfony\Component\HttpFoundation\Response;

class RoleAdmin
{
    /**
     * Handle an incoming request.
     */
    public function handle(Request $request, Closure $next): Response
    {
        // Cek apakah user sudah login
        if (!Auth::check()) {
            // Jika belum login, arahkan ke halaman login
            return redirect()->route('login');
        }

        // Cek apakah role user adalah 'admin'
        if (Auth::user()->role !== 'admin') {
            // Jika bukan admin, tampilkan error 403 (Akses Ditolak)
            abort(403, 'Akses Ditolak! Halaman ini hanya untuk Administrator.');
        }

        // Jika admin, lanjutkan request
        return $next($request);
    }
}