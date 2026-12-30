USE apotek_dev;

-- ====================================
-- 1. TABEL CABANG
-- ====================================

CREATE TABLE IF NOT EXISTS cabang (
    kode_cabang VARCHAR(10) PRIMARY KEY,
    nama_cabang VARCHAR(100) NOT NULL,
    alamat TEXT NOT NULL,
    telepon VARCHAR(20),
    status ENUM('aktif', 'nonaktif')
        NOT NULL DEFAULT 'aktif'
) ENGINE=InnoDB;

-- ====================================
-- 2. TABEL KATEGORI OBAT
-- ====================================

CREATE TABLE kategori_obat (
    kode_kategori VARCHAR(10) PRIMARY KEY,
    nama_kategori VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;

-- ====================================
-- 3. TABEL OBAT
-- ====================================

CREATE TABLE obat (
    kode_obat VARCHAR(10) PRIMARY KEY,
    nama_obat VARCHAR(100) NOT NULL,
    kode_kategori VARCHAR(10) NOT NULL,
    satuan VARCHAR(30) NOT NULL,
    harga_jual DECIMAL(12,2) NOT NULL,
    stok_minimum INT NOT NULL DEFAULT 0,

    CONSTRAINT fk_obat_kategori
        FOREIGN KEY (kode_kategori)
        REFERENCES kategori_obat(kode_kategori)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT chk_harga_obat
        CHECK (harga_jual >= 0),

    CONSTRAINT chk_stok_minimum
        CHECK (stok_minimum >= 0)

) ENGINE=InnoDB;

-- ====================================
-- 4. TABEL STOK
-- ====================================

CREATE TABLE stok (
    kode_cabang VARCHAR(10) NOT NULL,
    kode_obat VARCHAR(10) NOT NULL,
    jumlah_stok INT NOT NULL DEFAULT 0,

    PRIMARY KEY (kode_cabang, kode_obat),

    CONSTRAINT fk_stok_cabang
        FOREIGN KEY (kode_cabang)
        REFERENCES cabang(kode_cabang)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT fk_stok_obat
        FOREIGN KEY (kode_obat)
        REFERENCES obat(kode_obat)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT chk_jumlah_stok
        CHECK (jumlah_stok >= 0)

) ENGINE=InnoDB;

-- ====================================
-- 5. TABEL PENGGUNA
-- ====================================
CREATE TABLE pengguna (
    id_pengguna INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    nama_lengkap VARCHAR(100) NOT NULL,
    role ENUM('Admin Pusat','Apoteker','Kasir') NOT NULL,
    kode_cabang VARCHAR(10),
    status ENUM('aktif','nonaktif') NOT NULL DEFAULT 'aktif',
    CONSTRAINT fk_pengguna_cabang
        FOREIGN KEY (kode_cabang)
        REFERENCES cabang(kode_cabang)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    CONSTRAINT chk_role_cabang
        CHECK (
            (role = 'Admin Pusat' AND kode_cabang IS NULL)
            OR
            (role IN ('Apoteker','Kasir')
            AND kode_cabang IS NOT NULL)
        )
) ENGINE=InnoDB;
-- ====================================
-- 6. TABEL PENJUALAN
-- ====================================

CREATE TABLE penjualan (
    no_faktur VARCHAR(30) PRIMARY KEY,
    tanggal DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    kode_cabang VARCHAR(10) NOT NULL,
    id_pengguna INT NOT NULL,
    total DECIMAL(14,2) NOT NULL DEFAULT 0,
    CONSTRAINT fk_penjualan_cabang
        FOREIGN KEY (kode_cabang)
        REFERENCES cabang(kode_cabang)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_penjualan_pengguna
        FOREIGN KEY (id_pengguna)
        REFERENCES pengguna(id_pengguna)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT chk_total_penjualan
        CHECK (total >= 0)
) ENGINE=InnoDB;
-- ====================================
-- 7. TABEL DETAIL PENJUALAN 
-- ====================================
CREATE TABLE detail_penjualan (
    id_detail INT AUTO_INCREMENT PRIMARY KEY,
    no_faktur VARCHAR(30) NOT NULL,
    kode_obat VARCHAR(10) NOT NULL,
    jumlah INT NOT NULL,
    harga_satuan DECIMAL(12,2) NOT NULL,
    subtotal DECIMAL(14,2)
        GENERATED ALWAYS AS (jumlah * harga_satuan) STORED,
    CONSTRAINT fk_detail_penjualan
        FOREIGN KEY (no_faktur)
        REFERENCES penjualan(no_faktur)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_detail_obat
        FOREIGN KEY (kode_obat)
        REFERENCES obat(kode_obat)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT chk_jumlah_penjualan
        CHECK (jumlah > 0),
    CONSTRAINT chk_harga_satuan
        CHECK (harga_satuan >= 0),
    CONSTRAINT uq_faktur_obat
        UNIQUE (no_faktur, kode_obat)
) ENGINE=InnoDB;