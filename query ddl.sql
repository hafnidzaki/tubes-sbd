---parhan---
CREATE DATABASE IF NOT EXISTS db_tubes; 
USE db_tubes;

CREATE TABLE divisi(
    kode_divisi VARCHAR(10) PRIMARY KEY,
    nama_divisi VARCHAR(100)
);

---parhan---
CREATE TABLE karyawan(
    nik VARCHAR(20) PRIMARY KEY,
    nama VARCHAR(100),
    jenis_kelamin ENUM('Laki-laki','Perempuan'),
    no_hp VARCHAR(20),
    kode_divisi VARCHAR(10),
    FOREIGN KEY(kode_divisi) REFERENCES divisi(kode_divisi)
);

---azka---
CREATE TABLE jenis_pekerjaan(
    id_jenis_pekerjaan INT AUTO_INCREMENT PRIMARY KEY,
    nama_pekerjaan VARCHAR(100)
);

---azka---
CREATE TABLE upah_satuan(
    id_upah INT AUTO_INCREMENT PRIMARY KEY,
    harga_satuan DECIMAL(15,2),
    id_jenis_pekerjaan INT,
    FOREIGN KEY(id_jenis_pekerjaan)
    REFERENCES jenis_pekerjaan(id_jenis_pekerjaan)
);

---hafni---
CREATE TABLE stok_bahan(
    id_bahan INT AUTO_INCREMENT PRIMARY KEY,
    nama_bahan VARCHAR(100),
    jumlah_stok INT,
    satuan VARCHAR(20),
    harga_satuan DECIMAL(15,2),
    id_jenis_pekerjaan INT,
    FOREIGN KEY(id_jenis_pekerjaan)
    REFERENCES jenis_pekerjaan(id_jenis_pekerjaan)
);

---parhan---
CREATE TABLE rumah(
    id_rumah VARCHAR(20) PRIMARY KEY,
    tipe_rumah VARCHAR(50)
);

----parhan---
CREATE TABLE pembelian(
    id_pembelian VARCHAR(20) PRIMARY KEY,
    id_rumah VARCHAR(20),
    nama_pelanggan VARCHAR(100),
    no_hp_pelanggan VARCHAR(20),
    FOREIGN KEY(id_rumah) REFERENCES rumah(id_rumah)
);

---hafni---
CREATE TABLE tahap_pembangunan(
    id_tahap VARCHAR(20) PRIMARY KEY,
    deskripsi TEXT,
    volume DECIMAL(10,2),
    id_upah INT,
    id_pembelian VARCHAR(20),
    FOREIGN KEY(id_upah) REFERENCES upah_satuan(id_upah),
    FOREIGN KEY(id_pembelian) REFERENCES pembelian(id_pembelian)
);

---hafni---
CREATE TABLE tahap_bahan(
    id_tahap VARCHAR(20),
    id_bahan INT,
    jumlah_pakai INT,
    PRIMARY KEY(id_tahap,id_bahan),
    FOREIGN KEY(id_tahap) REFERENCES tahap_pembangunan(id_tahap),
    FOREIGN KEY(id_bahan) REFERENCES stok_bahan(id_bahan)
);

----hafni---
CREATE TABLE tahap_karyawan(
    id_tahap VARCHAR(20),
    nik VARCHAR(20),
    PRIMARY KEY(id_tahap,nik),
    FOREIGN KEY(id_tahap) REFERENCES tahap_pembangunan(id_tahap),
    FOREIGN KEY(nik) REFERENCES karyawan(nik)
);

---azka---
CREATE TABLE laporan_progres(
    id_progres VARCHAR(20) PRIMARY KEY,
    id_tahap VARCHAR(20),
    status ENUM('Belum Mulai','Sedang Berjalan','Selesai'),
    FOREIGN KEY(id_tahap) REFERENCES tahap_pembangunan(id_tahap)
);

