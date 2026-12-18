-- ============================================================
-- Database : db_simasetcontoh
-- Aplikasi : SIMASET (Sistem Manajemen Multi-Tabel Sederhana)
-- Skema    : Ujikom BNSP Pemrogram Muda - LSP Universitas IPWIJA
-- ============================================================

CREATE DATABASE IF NOT EXISTS `db_simasetcontoh`
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE `db_simasetcontoh`;

-- ------------------------------------------------------------
-- Tabel 1: tbl_pengguna
-- Menyimpan data pengguna (ID, Nama, Email unik)
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `tbl_pengguna` (
    `id_pengguna` INT(11) NOT NULL AUTO_INCREMENT,
    `nama` VARCHAR(100) NOT NULL,
    `email` VARCHAR(100) NOT NULL,
    PRIMARY KEY (`id_pengguna`),
    UNIQUE KEY `uq_tbl_pengguna_email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ------------------------------------------------------------
-- Tabel 2: tbl_produk
-- Menyimpan data produk/aset (ID, Nama Produk, Harga, Stock)
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `tbl_produk` (
    `id_produk` INT(11) NOT NULL AUTO_INCREMENT,
    `nama_produk` VARCHAR(100) NOT NULL,
    `harga` INT(11) NOT NULL DEFAULT 0,
    `stock` INT(11) NOT NULL DEFAULT 0,
    PRIMARY KEY (`id_produk`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ------------------------------------------------------------
-- Data Awal Contoh (opsional untuk verifikasi awal)
-- ------------------------------------------------------------
INSERT IGNORE INTO `tbl_pengguna` (`id_pengguna`, `nama`, `email`) VALUES
    (1, 'Andi Pratama', 'andi.pratama@ipwija.ac.id'),
    (2, 'Siti Rahmawati', 'siti.rahma@ipwija.ac.id');

INSERT IGNORE INTO `tbl_produk` (`id_produk`, `nama_produk`, `harga`, `stock`) VALUES
    (1, 'Laptop Asus VivoBook 14', 8500000, 10),
    (2, 'Proyektor Epson EB-X500', 6250000, 4);
