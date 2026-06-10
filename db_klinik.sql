-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 05 Jun 2026 pada 12.08
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_klinik`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `dokter`
--

CREATE TABLE `dokter` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama_dokter` varchar(100) NOT NULL,
  `spesialisasi` varchar(100) NOT NULL,
  `jadwal_jaga` varchar(100) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `dokter`
--

INSERT INTO `dokter` (`id`, `nama_dokter`, `spesialisasi`, `jadwal_jaga`, `created_at`, `updated_at`) VALUES
(1, 'dr. Andi Prasetyo', 'Umum', 'Senin & Rabu (08:00 - 12:00)', '2026-06-04 23:51:55', '2026-06-04 23:51:55'),
(2, 'dr. Budi Santoso', 'Gigi', 'Selasa & Kamis (09:00 - 13:00)', '2026-06-04 23:51:55', '2026-06-04 23:51:55'),
(3, 'dr. Dewi Lestari', 'Anak', 'Rabu & Jumat (10:00 - 14:00)', '2026-06-04 23:51:55', '2026-06-04 23:51:55'),
(4, 'dr. Siti Aminah', 'Kandungan', 'Senin & Kamis (13:00 - 16:00)', '2026-06-04 23:51:55', '2026-06-04 23:51:55'),
(5, 'dr. Rizki Firmansyah', 'Saraf', 'Selasa & Jumat (08:00 - 11:00)', '2026-06-04 23:51:55', '2026-06-04 23:51:55');

-- --------------------------------------------------------

--
-- Struktur dari tabel `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `kunjungans`
--

CREATE TABLE `kunjungans` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama_pasien` varchar(255) NOT NULL,
  `status` enum('Mahasiswa','Dosen','Umum') NOT NULL,
  `tanggal_kunjungan` date NOT NULL,
  `keluhan_utama` text NOT NULL,
  `tindakan_obat` text NOT NULL,
  `nama_dokter` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `kunjungan_pasien`
--

CREATE TABLE `kunjungan_pasien` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama_pasien` varchar(100) NOT NULL,
  `status` enum('Mahasiswa','Dosen','Umum') NOT NULL,
  `tanggal_kunjungan` date NOT NULL,
  `keluhan_utama` text NOT NULL,
  `tindakan_obat` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `dokter_id` bigint(20) UNSIGNED DEFAULT NULL,
  `dokumen` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `kunjungan_pasien`
--

INSERT INTO `kunjungan_pasien` (`id`, `nama_pasien`, `status`, `tanggal_kunjungan`, `keluhan_utama`, `tindakan_obat`, `created_at`, `updated_at`, `dokter_id`, `dokumen`) VALUES
(1, 'Clovis Senger V', 'Umum', '1980-01-03', 'Dolorum magnam quaerat maiores accusantium.', 'Optio ratione nulla officiis vel.', '2026-06-05 00:30:28', '2026-06-05 00:30:28', 5, NULL),
(2, 'Prof. Nina Cormier MD', 'Umum', '1981-10-27', 'Natus minus officiis quae libero.', 'Excepturi dolor iusto explicabo.', '2026-06-05 00:30:28', '2026-06-05 00:30:28', 1, NULL),
(3, 'Seth Walker', 'Umum', '1998-05-21', 'Repellat eum quibusdam veniam veniam.', 'Placeat veniam culpa provident eos.', '2026-06-05 00:30:28', '2026-06-05 00:30:28', 4, NULL),
(4, 'Lewis Langworth', 'Mahasiswa', '2003-08-03', 'Modi quia ratione quisquam qui modi ut.', 'Modi velit cupiditate.', '2026-06-05 00:30:28', '2026-06-05 00:30:28', 1, NULL),
(5, 'Mr. Brock Jakubowski', 'Umum', '2009-11-01', 'Explicabo eum perferendis et dignissimos.', 'Repellat et rerum sapiente occaecati nostrum.', '2026-06-05 00:30:28', '2026-06-05 00:30:28', 1, NULL),
(6, 'Miss Alvina Prohaska Sr.', 'Dosen', '2004-04-05', 'Quia iure maiores eaque.', 'Quaerat et aliquid.', '2026-06-05 00:30:28', '2026-06-05 00:30:28', 2, NULL),
(7, 'Danial Conroy III', 'Dosen', '2003-05-28', 'Voluptas debitis minus nihil sed aut beatae.', 'Accusantium quis necessitatibus et.', '2026-06-05 00:30:28', '2026-06-05 00:30:28', 5, NULL),
(8, 'Miss Bettye Toy', 'Dosen', '2016-06-05', 'Autem sit amet id.', 'Error eum consequatur vero veniam.', '2026-06-05 00:30:28', '2026-06-05 00:30:28', 5, NULL),
(9, 'Alvina Romaguera', 'Dosen', '2022-11-21', 'Non numquam similique aut qui et.', 'Numquam dolor dolorem eaque.', '2026-06-05 00:30:28', '2026-06-05 00:30:28', 5, NULL),
(10, 'Heath Schneider', 'Dosen', '1982-08-21', 'Minus doloremque praesentium porro.', 'Adipisci quo et ab qui aliquid.', '2026-06-05 00:30:28', '2026-06-05 00:30:28', 1, NULL),
(11, 'Angus Moore', 'Mahasiswa', '1996-11-13', 'Autem id commodi voluptatem quia.', 'Ut voluptatem culpa.', '2026-06-05 00:30:28', '2026-06-05 00:30:28', 4, NULL),
(12, 'Prof. Letitia Spinka', 'Umum', '1984-09-25', 'Suscipit et numquam possimus.', 'Earum explicabo officia culpa id.', '2026-06-05 00:30:28', '2026-06-05 00:30:28', 1, NULL),
(13, 'Forrest Morissette II', 'Mahasiswa', '1994-03-15', 'Et dolorum reprehenderit sunt pariatur deleniti aut.', 'Neque provident atque magnam et.', '2026-06-05 00:30:28', '2026-06-05 00:30:28', 1, NULL),
(14, 'Zetta McLaughlin', 'Dosen', '2020-06-21', 'Qui alias at harum soluta.', 'Incidunt et sit vero.', '2026-06-05 00:30:28', '2026-06-05 00:30:28', 3, NULL),
(15, 'Elena Leannon', 'Umum', '1999-05-18', 'Distinctio molestias sed quis.', 'Ipsa labore vero et et.', '2026-06-05 00:30:28', '2026-06-05 00:30:28', 5, NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(19, '2026_06_05_054107_create_dokters_table', 1),
(23, '0001_01_01_000000_create_users_table', 2),
(24, '0001_01_01_000001_create_cache_table', 2),
(25, '0001_01_01_000002_create_jobs_table', 2),
(26, '2026_05_16_032232_create_kunjungans_table', 2),
(27, '2026_06_05_030342_add_role_to_users_table', 2),
(28, '2026_06_05_054555_create_kunjungan_pasien_table', 2),
(29, '2026_06_05_060122_create_dokter_table', 2),
(30, '2026_06_05_060433_add_dokter_id_to_kunjungan_pasien_table', 2),
(31, '2026_06_05_082740_add_dokumen_to_kunjungan_pasien_table', 3);

-- --------------------------------------------------------

--
-- Struktur dari tabel `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('s9pTFhWAiZhi6cw7hlAMPWw79larSTEhnpFpaFw3', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.123.0 Chrome/148.0.7778.97 Electron/42.2.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiRktrSWxBbGhZSjRPZzZYV2I2anNTR2YycDVjUmhPVGNDSUcxUlp0UiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mzg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9rdW5qdW5nYW4vY3JlYXRlIjtzOjU6InJvdXRlIjtzOjE2OiJrdW5qdW5nYW4uY3JlYXRlIjt9czozOiJ1cmwiO2E6MDp7fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjE7fQ==', 1780653988);

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `role` enum('admin','user') NOT NULL DEFAULT 'user',
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `role`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Admin', 'admin@klinik.com', 'admin', NULL, '$2y$12$Y/07DQsAFNO9dVkBEcgoiOzRiV6nT/cAe62wGK7QjplD0DwU6fWcm', NULL, '2026-06-05 00:07:57', '2026-06-05 00:12:30'),
(2, 'User', 'user@klinik.com', 'user', NULL, '$2y$12$7mMbIFCqd8UG7y3t/ihB8Ou6Wwc8Bfy32Pjpke6JccWMl3Tnw44hG', NULL, '2026-06-05 00:17:52', '2026-06-05 00:17:52');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indeks untuk tabel `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indeks untuk tabel `dokter`
--
ALTER TABLE `dokter`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indeks untuk tabel `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indeks untuk tabel `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `kunjungans`
--
ALTER TABLE `kunjungans`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `kunjungan_pasien`
--
ALTER TABLE `kunjungan_pasien`
  ADD PRIMARY KEY (`id`),
  ADD KEY `kunjungan_pasien_dokter_id_foreign` (`dokter_id`);

--
-- Indeks untuk tabel `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indeks untuk tabel `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `dokter`
--
ALTER TABLE `dokter`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `kunjungans`
--
ALTER TABLE `kunjungans`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `kunjungan_pasien`
--
ALTER TABLE `kunjungan_pasien`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT untuk tabel `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `kunjungan_pasien`
--
ALTER TABLE `kunjungan_pasien`
  ADD CONSTRAINT `kunjungan_pasien_dokter_id_foreign` FOREIGN KEY (`dokter_id`) REFERENCES `dokter` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
