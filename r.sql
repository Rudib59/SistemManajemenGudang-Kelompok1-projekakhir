-- =========================================
-- DATABASE
-- =========================================
CREATE DATABASE sistem_manajemen_gudang;
USE sistem_manajemen_gudang;

-- =========================================
-- TABEL MASTER
-- =========================================

-- 1. TABEL KATEGORI
CREATE TABLE kategori (
    id_kategori INT AUTO_INCREMENT PRIMARY KEY,
    nama_kategori VARCHAR(100) NOT NULL
);

-- 2. TABEL SUPPLIER
CREATE TABLE supplier (
    id_supplier INT AUTO_INCREMENT PRIMARY KEY,
    nama_supplier VARCHAR(100) NOT NULL,
    alamat TEXT,
    no_telp VARCHAR(20)
);

-- 3. TABEL LOKASI GUDANG
CREATE TABLE lokasi_gudang (
    id_lokasi INT AUTO_INCREMENT PRIMARY KEY,
    nama_lokasi VARCHAR(100) NOT NULL
);

-- 4. TABEL PEGAWAI
CREATE TABLE pegawai (
    id_pegawai INT AUTO_INCREMENT PRIMARY KEY,
    nama_pegawai VARCHAR(100) NOT NULL,
    jabatan VARCHAR(100)
);

-- 5. TABEL PRODUK
CREATE TABLE produk (
    id_produk INT AUTO_INCREMENT PRIMARY KEY,
    nama_produk VARCHAR(100) NOT NULL,
    id_kategori INT,
    id_supplier INT,
    id_lokasi INT NULL,
    stok INT DEFAULT 0,
    harga DECIMAL(12,2),

    CONSTRAINT fk_produk_kategori
    FOREIGN KEY (id_kategori)
    REFERENCES kategori(id_kategori)
    ON DELETE RESTRICT,

    CONSTRAINT fk_produk_supplier
    FOREIGN KEY (id_supplier)
    REFERENCES supplier(id_supplier)
    ON DELETE RESTRICT,

    CONSTRAINT fk_produk_lokasi
    FOREIGN KEY (id_lokasi)
    REFERENCES lokasi_gudang(id_lokasi)
    ON DELETE SET NULL
);

-- =========================================
-- TABEL TRANSAKSI
-- =========================================

-- 6. TABEL BARANG MASUK
CREATE TABLE barang_masuk (
    id_masuk INT AUTO_INCREMENT PRIMARY KEY,
    tanggal_masuk DATE NOT NULL,
    id_produk INT,
    jumlah INT NOT NULL,
    id_supplier INT NULL,
    id_pegawai INT NULL,

    CONSTRAINT fk_masuk_produk
    FOREIGN KEY (id_produk)
    REFERENCES produk(id_produk)
    ON DELETE RESTRICT,

    CONSTRAINT fk_masuk_supplier
    FOREIGN KEY (id_supplier)
    REFERENCES supplier(id_supplier)
    ON DELETE SET NULL,

    CONSTRAINT fk_masuk_pegawai
    FOREIGN KEY (id_pegawai)
    REFERENCES pegawai(id_pegawai)
    ON DELETE SET NULL
);

-- 7. TABEL BARANG KELUAR
CREATE TABLE barang_keluar (
    id_keluar INT AUTO_INCREMENT PRIMARY KEY,
    tanggal_keluar DATE NOT NULL,
    id_produk INT,
    jumlah INT NOT NULL,
    id_pegawai INT NULL,

    CONSTRAINT fk_keluar_produk
    FOREIGN KEY (id_produk)
    REFERENCES produk(id_produk)
    ON DELETE RESTRICT,

    CONSTRAINT fk_keluar_pegawai
    FOREIGN KEY (id_pegawai)
    REFERENCES pegawai(id_pegawai)
    ON DELETE SET NULL
);