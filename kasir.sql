<?php
session_start();
include "koneksi.php";

if (!isset($_SESSION['user_id']) || $_SESSION['role'] != 'admin') {
    header("Location: login.php");
    exit();
}

$sql = "SELECT s.*, u.nama AS penyewa, m.merk, m.no_polisi
        FROM sewa s
        JOIN users u ON s.penyewa_id=u.id
        JOIN motor m ON s.motor_id=m.id
        ORDER BY s.id DESC";
$result = $conn->query($sql);
?>
<h2>Laporan Penyewaan</h2>
<table border="1" cellpadding="8">
<tr>
    <th>ID</th><th>Penyewa</th><th>Motor</th><th>Durasi</th>
    <th>Total Biaya</th><th>Status</th>
</tr>
<?php while($row=$result->fetch_assoc()): ?>
<tr>
    <td><?= $row['id'] ?></td>
    <td><?= $row['penyewa'] ?></td>
    <td><?= $row['merk'] ?> (<?= $row['no_polisi'] ?>)</td>
    <td><?= $row['durasi'] ?> hari</td>
    <td>Rp <?= number_format($row['total_biaya'],0,',','.') ?></td>
    <td><?= $row['status_sewa'] ?></td>
</tr>
<?php endwhile; ?>
</table>-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 06 Sep 2025 pada 10.58
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.1.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `kasir`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `features`
--

CREATE TABLE `features` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `features`
--

INSERT INTO `features` (`id`, `name`) VALUES
(1, 'Login'),
(2, 'Logout'),
(3, 'CRUD data konsumen'),
(4, 'CRUD data petugas'),
(5, 'CRUD data jenis pembayaran'),
(6, 'Entri transaksi Order'),
(7, 'Lihat history Order'),
(8, 'Generate laporan');

-- --------------------------------------------------------

--
-- Struktur dari tabel `jenis_pembayaran`
--

CREATE TABLE `jenis_pembayaran` (
  `id` int(11) NOT NULL,
  `nama_jenis` varchar(50) NOT NULL,
  `keterangan` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `jenis_pembayaran`
--

INSERT INTO `jenis_pembayaran` (`id`, `nama_jenis`, `keterangan`) VALUES
(1, 'CASH', 'pembayaran tunai'),
(3, 'DANA', 'pembayaran wallet'),
(4, 'OVO', 'pembayaran online'),
(6, 'ATM', 'uang pinjam');

-- --------------------------------------------------------

--
-- Struktur dari tabel `keranjang`
--

CREATE TABLE `keranjang` (
  `id` int(11) NOT NULL,
  `id_konsumen` int(11) NOT NULL,
  `id_produk` int(11) NOT NULL,
  `jumlah` int(11) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `konsumen`
--

CREATE TABLE `konsumen` (
  `id_konsumen` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `alamat` text DEFAULT NULL,
  `telepon` varchar(20) DEFAULT NULL,
  `status` enum('aktif','nonaktif') DEFAULT 'aktif'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `konsumen`
--

INSERT INTO `konsumen` (`id_konsumen`, `nama`, `alamat`, `telepon`, `status`) VALUES
(13, 'biban', 'karawang', '876', 'aktif'),
(14, 'wahyu', 'ciamis', '08234', 'aktif'),
(17, 'jaja', 'bnh', '55', 'aktif'),
(18, 'wahyu', 'tru', '67', 'aktif'),
(19, 'amalia zakiah', 'selasari', '087654', 'aktif'),
(20, 'hilma', 'kawali', '4556', 'aktif'),
(21, 'ROSA', 'KAWALI', '12367', 'aktif'),
(22, 'SRI', 'rt', '45', 'aktif');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pembayaran`
--

CREATE TABLE `pembayaran` (
  `id` int(11) NOT NULL,
  `id_transaksi` int(11) NOT NULL,
  `id_jenis` int(11) NOT NULL,
  `jumlah_bayar` decimal(12,2) NOT NULL,
  `jumlah_kembalian` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `pembayaran`
--

INSERT INTO `pembayaran` (`id`, `id_transaksi`, `id_jenis`, `jumlah_bayar`, `jumlah_kembalian`) VALUES
(21, 23, 1, 500000.00, 0),
(22, 34, 3, 200000.00, 0),
(23, 35, 1, 200000.00, 0),
(24, 36, 1, 400000.00, 0),
(25, 37, 1, 120000.00, 0),
(26, 38, 1, 100000.00, 0),
(27, 39, 3, 500000.00, 0),
(28, 40, 1, 1000000.00, 0),
(29, 41, 1, 200000.00, 0),
(30, 42, 1, 300000.00, 0),
(31, 43, 1, 200000.00, 0),
(32, 44, 1, 200000.00, 0),
(33, 45, 1, 1000000.00, 0),
(34, 46, 1, 120000.00, 0),
(35, 47, 1, 200000.00, 0),
(36, 48, 1, 500000.00, 0),
(37, 49, 1, 500000.00, 0),
(38, 50, 3, 120000.00, 0),
(39, 51, 1, 300000.00, 0),
(40, 54, 1, 400000.00, 0),
(41, 55, 1, 400000.00, 0),
(42, 56, 1, 200000.00, 0);

-- --------------------------------------------------------

--
-- Struktur dari tabel `petugas`
--

CREATE TABLE `petugas` (
  `id_petugas` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `status` enum('aktif','nonaktif') NOT NULL DEFAULT 'aktif'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `petugas`
--

INSERT INTO `petugas` (`id_petugas`, `nama`, `username`, `password`, `status`) VALUES
(20, 'meli', '@123', '1234', 'aktif'),
(23, 'kayla', '@rec', '765', 'aktif'),
(25, 'arsya', '@arsya123', '123', 'aktif'),
(26, 'amalia', '@username123', '09876534', 'aktif'),
(27, 'sri', '@SRI89', '1235', 'aktif'),
(28, 'amaliaZ', '@ufhhjk', '13556', 'aktif');

-- --------------------------------------------------------

--
-- Struktur dari tabel `produk`
--

CREATE TABLE `produk` (
  `id` int(11) NOT NULL,
  `id_produk` varchar(20) DEFAULT NULL,
  `nama_produk` varchar(255) NOT NULL,
  `harga` decimal(10,2) NOT NULL,
  `harga_satuan` decimal(12,2) NOT NULL DEFAULT 0.00,
  `stok` int(11) DEFAULT 0,
  `satuan` varchar(20) DEFAULT 'pcs',
  `deskripsi` text DEFAULT NULL,
  `tanggal_input` datetime DEFAULT current_timestamp(),
  `diskon` decimal(5,2) DEFAULT 0.00,
  `gambar` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `produk`
--

INSERT INTO `produk` (`id`, `id_produk`, `nama_produk`, `harga`, `harga_satuan`, `stok`, `satuan`, `deskripsi`, `tanggal_input`, `diskon`, `gambar`) VALUES
(8, NULL, 'mie ', 12000.00, 0.00, 0, 'pcs', NULL, '2025-09-03 00:00:00', 0.00, '1756625342_68b3f194addb7-foto.jpg'),
(19, 'pro1234', 'mie ayam', 30000.00, 5000.00, 1, 'pcs', 'hidangan Indonesia populer dari mi gandum kuning yang disajikan dengan daging ayam yang dibumbui, sayuran, dan terkadang pangsit, serta kuah kaldu', '2025-09-10 00:00:00', 0.00, '1756882179_mie_ayam.jpg');

-- --------------------------------------------------------

--
-- Struktur dari tabel `roles`
--

CREATE TABLE `roles` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `roles`
--

INSERT INTO `roles` (`id`, `name`) VALUES
(1, 'Administrator'),
(2, 'Petugas'),
(3, 'Pimpinan'),
(4, 'Konsumen');

-- --------------------------------------------------------

--
-- Struktur dari tabel `role_feature`
--

CREATE TABLE `role_feature` (
  `id` int(11) NOT NULL,
  `role_id` int(11) DEFAULT NULL,
  `feature_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `role_feature`
--

INSERT INTO `role_feature` (`id`, `role_id`, `feature_id`) VALUES
(1, 1, 1),
(2, 1, 2),
(3, 1, 3),
(4, 1, 4),
(5, 1, 5),
(6, 1, 6),
(7, 1, 7),
(8, 1, 8),
(9, 2, 1),
(10, 2, 2),
(11, 2, 3),
(12, 2, 6),
(13, 2, 7),
(14, 3, 1),
(15, 3, 2),
(16, 3, 7),
(17, 4, 7);

-- --------------------------------------------------------

--
-- Struktur dari tabel `transaksi`
--

CREATE TABLE `transaksi` (
  `id` int(11) NOT NULL,
  `id_petugas` int(11) NOT NULL,
  `id_konsumen` int(11) NOT NULL,
  `id_produk` int(11) NOT NULL,
  `qty` int(11) NOT NULL DEFAULT 1,
  `satuan` varchar(20) DEFAULT NULL,
  `jumlah_harga` decimal(15,2) NOT NULL,
  `jumlah_bayar` decimal(15,2) NOT NULL,
  `jumlah_uang` decimal(15,2) NOT NULL,
  `jumlah_kembali` decimal(15,2) NOT NULL,
  `total` decimal(12,2) NOT NULL,
  `tanggal` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `transaksi`
--

INSERT INTO `transaksi` (`id`, `id_petugas`, `id_konsumen`, `id_produk`, `qty`, `satuan`, `jumlah_harga`, `jumlah_bayar`, `jumlah_uang`, `jumlah_kembali`, `total`, `tanggal`) VALUES
(23, 20, 14, 0, 1, NULL, 0.00, 0.00, 0.00, 0.00, 200000.00, '2025-08-30 17:53:01'),
(34, 23, 14, 0, 1, NULL, 0.00, 0.00, 0.00, 0.00, 30000.00, '2025-08-31 02:53:00'),
(35, 20, 20, 19, 10, NULL, 100000.00, 200000.00, 200.00, 100.00, 0.00, '2025-09-03 09:27:12'),
(36, 25, 19, 8, 13, NULL, 156000.00, 400000.00, 400.00, 244.00, 0.00, '2025-09-03 09:42:02'),
(37, 20, 14, 19, 12, NULL, 120000.00, 120000.00, 0.00, 0.00, 0.00, '2025-09-04 03:02:57'),
(38, 20, 19, 19, 5, NULL, 50000.00, 100000.00, 0.00, 0.00, 0.00, '2025-09-04 04:07:56'),
(39, 20, 14, 8, 23, NULL, 276000.00, 500000.00, 0.00, 0.00, 0.00, '2025-09-04 04:09:09'),
(40, 20, 20, 19, 30, NULL, 300000.00, 1000000.00, 0.00, 0.00, 0.00, '2025-09-04 04:12:20'),
(41, 25, 18, 8, 12, NULL, 144000.00, 200000.00, 0.00, 0.00, 0.00, '2025-09-04 04:18:12'),
(42, 23, 13, 8, 13, NULL, 156000.00, 300000.00, 0.00, 0.00, 0.00, '2025-09-04 04:27:03'),
(43, 25, 19, 8, 13, NULL, 156000.00, 200000.00, 0.00, 0.00, 0.00, '2025-09-04 04:29:19'),
(44, 20, 13, 19, 12, NULL, 120000.00, 200000.00, 0.00, 0.00, 0.00, '2025-09-04 04:30:17'),
(45, 23, 14, 19, 13, NULL, 130000.00, 1000000.00, 0.00, 0.00, 0.00, '2025-09-04 04:36:12'),
(46, 23, 13, 8, 1, NULL, 12000.00, 120000.00, 0.00, 0.00, 0.00, '2025-09-04 04:44:25'),
(47, 25, 17, 19, 12, NULL, 120000.00, 200000.00, 0.00, 0.00, 0.00, '2025-09-04 04:56:08'),
(48, 20, 13, 8, 20, NULL, 240000.00, 500000.00, 0.00, 0.00, 0.00, '2025-09-04 07:46:16'),
(49, 20, 13, 8, 20, NULL, 240000.00, 500000.00, 0.00, 0.00, 0.00, '2025-09-04 07:46:40'),
(50, 23, 14, 8, 1, NULL, 12000.00, 120000.00, 0.00, 0.00, 0.00, '2025-09-06 08:06:05'),
(51, 20, 19, 19, 1, NULL, 10000.00, 300000.00, 0.00, 0.00, 0.00, '2025-09-06 08:11:09'),
(52, 23, 14, 0, 1, NULL, 450000.00, 800000.00, 0.00, 0.00, 0.00, '2025-09-06 08:52:18'),
(53, 23, 13, 0, 1, NULL, 360000.00, 400000.00, 0.00, 0.00, 0.00, '2025-09-06 09:15:08'),
(54, 23, 13, 0, 1, NULL, 360000.00, 400000.00, 0.00, 0.00, 0.00, '2025-09-06 09:15:44'),
(55, 20, 14, 0, 1, NULL, 390000.00, 400000.00, 0.00, 0.00, 0.00, '2025-09-06 09:17:07'),
(56, 20, 18, 0, 1, NULL, 180000.00, 200000.00, 0.00, 0.00, 0.00, '2025-09-06 10:02:19');

-- --------------------------------------------------------

--
-- Struktur dari tabel `transaksi_detail`
--

CREATE TABLE `transaksi_detail` (
  `id` int(11) NOT NULL,
  `id_transaksi` int(11) NOT NULL,
  `id_produk` int(11) NOT NULL,
  `qty` int(11) NOT NULL,
  `harga` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `transaksi_detail`
--

INSERT INTO `transaksi_detail` (`id`, `id_transaksi`, `id_produk`, `qty`, `harga`) VALUES
(1, 54, 8, 30, 12000),
(2, 55, 19, 13, 30000),
(3, 56, 19, 6, 30000);

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL,
  `nama_lengkap` varchar(100) NOT NULL,
  `role_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `nama_lengkap`, `role_id`) VALUES
(1, 'admin', '12345', 'Administrator', 1),
(2, 'petugas', '12345', 'Petugas ', 2),
(3, 'pimpinan', '12345', 'pimpinan', 3),
(4, 'konsumen', '12345', 'konsumen', 4);

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `features`
--
ALTER TABLE `features`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `jenis_pembayaran`
--
ALTER TABLE `jenis_pembayaran`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nama_jenis` (`nama_jenis`);

--
-- Indeks untuk tabel `keranjang`
--
ALTER TABLE `keranjang`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_konsumen` (`id_konsumen`),
  ADD KEY `id_produk` (`id_produk`);

--
-- Indeks untuk tabel `konsumen`
--
ALTER TABLE `konsumen`
  ADD PRIMARY KEY (`id_konsumen`);

--
-- Indeks untuk tabel `pembayaran`
--
ALTER TABLE `pembayaran`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_transaksi` (`id_transaksi`),
  ADD KEY `id_jenis` (`id_jenis`);

--
-- Indeks untuk tabel `petugas`
--
ALTER TABLE `petugas`
  ADD PRIMARY KEY (`id_petugas`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indeks untuk tabel `produk`
--
ALTER TABLE `produk`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `role_feature`
--
ALTER TABLE `role_feature`
  ADD PRIMARY KEY (`id`),
  ADD KEY `role_id` (`role_id`),
  ADD KEY `feature_id` (`feature_id`);

--
-- Indeks untuk tabel `transaksi`
--
ALTER TABLE `transaksi`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_petugas` (`id_petugas`),
  ADD KEY `id_konsumen` (`id_konsumen`);

--
-- Indeks untuk tabel `transaksi_detail`
--
ALTER TABLE `transaksi_detail`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_transaksi` (`id_transaksi`),
  ADD KEY `id_produk` (`id_produk`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD KEY `role_id` (`role_id`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `features`
--
ALTER TABLE `features`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT untuk tabel `jenis_pembayaran`
--
ALTER TABLE `jenis_pembayaran`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT untuk tabel `keranjang`
--
ALTER TABLE `keranjang`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `konsumen`
--
ALTER TABLE `konsumen`
  MODIFY `id_konsumen` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT untuk tabel `pembayaran`
--
ALTER TABLE `pembayaran`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT untuk tabel `petugas`
--
ALTER TABLE `petugas`
  MODIFY `id_petugas` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT untuk tabel `produk`
--
ALTER TABLE `produk`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT untuk tabel `roles`
--
ALTER TABLE `roles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `role_feature`
--
ALTER TABLE `role_feature`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT untuk tabel `transaksi`
--
ALTER TABLE `transaksi`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=57;

--
-- AUTO_INCREMENT untuk tabel `transaksi_detail`
--
ALTER TABLE `transaksi_detail`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `keranjang`
--
ALTER TABLE `keranjang`
  ADD CONSTRAINT `keranjang_ibfk_1` FOREIGN KEY (`id_konsumen`) REFERENCES `konsumen` (`id_konsumen`),
  ADD CONSTRAINT `keranjang_ibfk_2` FOREIGN KEY (`id_produk`) REFERENCES `produk` (`id`);

--
-- Ketidakleluasaan untuk tabel `pembayaran`
--
ALTER TABLE `pembayaran`
  ADD CONSTRAINT `pembayaran_ibfk_1` FOREIGN KEY (`id_transaksi`) REFERENCES `transaksi` (`id`),
  ADD CONSTRAINT `pembayaran_ibfk_2` FOREIGN KEY (`id_jenis`) REFERENCES `jenis_pembayaran` (`id`);

--
-- Ketidakleluasaan untuk tabel `role_feature`
--
ALTER TABLE `role_feature`
  ADD CONSTRAINT `role_feature_ibfk_1` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`),
  ADD CONSTRAINT `role_feature_ibfk_2` FOREIGN KEY (`feature_id`) REFERENCES `features` (`id`);

--
-- Ketidakleluasaan untuk tabel `transaksi`
--
ALTER TABLE `transaksi`
  ADD CONSTRAINT `transaksi_ibfk_1` FOREIGN KEY (`id_petugas`) REFERENCES `petugas` (`id_petugas`),
  ADD CONSTRAINT `transaksi_ibfk_2` FOREIGN KEY (`id_konsumen`) REFERENCES `konsumen` (`id_konsumen`);

--
-- Ketidakleluasaan untuk tabel `transaksi_detail`
--
ALTER TABLE `transaksi_detail`
  ADD CONSTRAINT `transaksi_detail_ibfk_1` FOREIGN KEY (`id_transaksi`) REFERENCES `transaksi` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `transaksi_detail_ibfk_2` FOREIGN KEY (`id_produk`) REFERENCES `produk` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_ibfk_1` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
