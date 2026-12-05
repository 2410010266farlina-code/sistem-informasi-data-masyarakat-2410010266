-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 05 Des 2026 pada 06.54
-- Versi server: 10.11.19-MariaDB
-- Versi PHP: 8.3.37

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Basis data: `masyarakat_2410010266final`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `keluarga`
--

CREATE TABLE `keluarga` (
  `id_keluarga` varchar(20) NOT NULL,
  `kepala_keluarga` varchar(50) NOT NULL,
  `alamat` text DEFAULT NULL,
  `dusun` varchar(30) DEFAULT NULL,
  `rt` varchar(2) DEFAULT NULL,
  `rw` varchar(2) DEFAULT NULL,
  `ekonomi` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `keluarga`
--

INSERT INTO `keluarga` (`id_keluarga`, `kepala_keluarga`, `alamat`, `dusun`, `rt`, `rw`, `ekonomi`) VALUES
('KK001', 'Ahmad Fauzan', 'Jl. Melati No. 10', 'Melati', '01', '02', 'Menengah'),
('KK002', 'Budi Santoso', 'Jl. Mawar No. 25', 'Mawar', '02', '03', 'Menengah'),
('KK003', 'Andi Saputra', 'Jl. Kenanga No. 15', 'Kenanga', '03', '01', 'Menengah');

-- --------------------------------------------------------

--
-- Struktur dari tabel `mutasi_warga`
--

CREATE TABLE `mutasi_warga` (
  `id_mutasi` mediumint(9) NOT NULL,
  `id_warga` varchar(20) NOT NULL,
  `jenis_mutasi` varchar(15) NOT NULL,
  `tanggal` date NOT NULL,
  `keterangan` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `mutasi_warga`
--

INSERT INTO `mutasi_warga` (`id_mutasi`, `id_warga`, `jenis_mutasi`, `tanggal`, `keterangan`) VALUES
(1, '6271010101010001', 'Masuk', '2026-01-15', 'Pindah masuk ke wilayah desa'),
(2, '6271010101010002', 'Masuk', '2026-02-10', 'Pindah masuk ke wilayah desa'),
(3, '6271010101010003', 'Masuk', '2026-02-20', 'Pindah masuk ke wilayah desa'),
(4, '6271010101010006', 'Lahir', '2008-01-25', 'Kelahiran warga baru'),
(5, '6271010101010007', 'Lahir', '2010-09-05', 'Kelahiran warga baru');

-- --------------------------------------------------------

--
-- Struktur dari tabel `warga`
--

CREATE TABLE `warga` (
  `no_ktp` varchar(20) NOT NULL,
  `id_keluarga` varchar(20) NOT NULL,
  `nama` varchar(50) NOT NULL,
  `agama` varchar(20) DEFAULT NULL,
  `t_lahir` varchar(20) DEFAULT NULL,
  `tgl_lahir` date DEFAULT NULL,
  `j_kel` enum('L','W') DEFAULT NULL,
  `gol_darah` varchar(2) DEFAULT NULL,
  `w_negara` varchar(20) DEFAULT NULL,
  `pendidikan` varchar(10) DEFAULT NULL,
  `pekerjaan` varchar(30) DEFAULT NULL,
  `s_nikah` varchar(20) DEFAULT NULL,
  `status` enum('1','0') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `warga`
--

INSERT INTO `warga` (`no_ktp`, `id_keluarga`, `nama`, `agama`, `t_lahir`, `tgl_lahir`, `j_kel`, `gol_darah`, `w_negara`, `pendidikan`, `pekerjaan`, `s_nikah`, `status`) VALUES
('6271010101010001', 'KK003', 'Farlina Aprilianti', 'Islam', 'Banjarmasin', '2006-04-12', 'W', 'O', 'Indonesia', 'SMA', 'Mahasiswa', 'Belum Kawin', '1'),
('6271010101010002', 'KK003', 'Riviana Putri', 'Islam', 'Banjarmasin', '2005-08-21', 'W', 'A', 'Indonesia', 'SMA', 'Mahasiswa', 'Belum Kawin', '1'),
('6271010101010003', 'KK003', 'Dale Pratama', 'Islam', 'Banjarmasin', '2005-11-15', 'L', 'B', 'Indonesia', 'SMA', 'Mahasiswa', 'Belum Kawin', '1'),
('6271010101010004', 'KK001', 'Ahmad Abidin', 'Islam', 'Banjarmasin', '1980-02-10', 'L', 'O', 'Indonesia', 'SMA', 'Wiraswasta', 'Kawin', '1'),
('6271010101010005', 'KK001', 'Siti Rahma', 'Islam', 'Banjarmasin', '1983-06-18', 'W', 'A', 'Indonesia', 'SMA', 'Ibu Rumah Tangga', 'Kawin', '1'),
('6271010101010006', 'KK001', 'Muhammad Rizky', 'Islam', 'Banjarmasin', '2008-01-25', 'L', 'B', 'Indonesia', 'SMP', 'Pelajar', 'Belum Kawin', '1'),
('6271010101010007', 'KK001', 'Nur Aisyah', 'Islam', 'Banjarmasin', '2010-09-05', 'W', 'O', 'Indonesia', 'SMP', 'Pelajar', 'Belum Kawin', '1'),
('6271010101010008', 'KK002', 'Budi Santoso', 'Islam', 'Banjarmasin', '1978-12-01', 'L', 'AB', 'Indonesia', 'SMA', 'Pedagang', 'Kawin', '1'),
('6271010101010009', 'KK002', 'Dewi Lestari', 'Islam', 'Banjarmasin', '1982-03-14', 'W', 'B', 'Indonesia', 'SMA', 'Guru', 'Kawin', '1'),
('6271010101010010', 'KK003', 'Andi Saputra', 'Islam', 'Banjarmasin', '2004-07-30', 'L', 'A', 'Indonesia', 'SMA', 'Mahasiswa', 'Belum Kawin', '1');

--
-- Indeks untuk tabel yang dibuang
--

--
-- Indeks untuk tabel `keluarga`
--
ALTER TABLE `keluarga`
  ADD PRIMARY KEY (`id_keluarga`);

--
-- Indeks untuk tabel `mutasi_warga`
--
ALTER TABLE `mutasi_warga`
  ADD PRIMARY KEY (`id_mutasi`),
  ADD KEY `fk_mutasi_warga` (`id_warga`);

--
-- Indeks untuk tabel `warga`
--
ALTER TABLE `warga`
  ADD PRIMARY KEY (`no_ktp`),
  ADD KEY `fk_warga_keluarga` (`id_keluarga`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `mutasi_warga`
--
ALTER TABLE `mutasi_warga`
  MODIFY `id_mutasi` mediumint(9) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `mutasi_warga`
--
ALTER TABLE `mutasi_warga`
  ADD CONSTRAINT `fk_mutasi_warga` FOREIGN KEY (`id_warga`) REFERENCES `warga` (`no_ktp`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `warga`
--
ALTER TABLE `warga`
  ADD CONSTRAINT `fk_warga_keluarga` FOREIGN KEY (`id_keluarga`) REFERENCES `keluarga` (`id_keluarga`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
