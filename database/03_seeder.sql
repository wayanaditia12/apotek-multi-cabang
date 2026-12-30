USE apotek_dev;
-- ====================================
-- 1. DATA CABANG
-- ====================================

INSERT INTO cabang
    (kode_cabang, nama_cabang, alamat, telepon, status)
VALUES
    ('C01', 'Apotek Jakarta', 'Jl. Merdeka No. 10', '021123456', 'aktif'),
    ('C02', 'Apotek Bogor', 'Jl. Pajajaran No. 20', '0251123456', 'aktif'),
    ('C03', 'Apotek Depok', 'Jl. Margonda No. 30', '021765432', 'aktif'),
    ('C04', 'Apotek Tangerang', 'Jl. Sudirman No. 40', '021987654', 'aktif'),
    ('C05', 'Apotek Bekasi', 'Jl. Ahmad Yani No. 50', '021456789', 'aktif');

-- ====================================
-- 2. DATA KATEGORI OBAT
-- ====================================

INSERT INTO kategori_obat
    (kode_kategori, nama_kategori)
VALUES
    ('K01', 'Obat Bebas'),
    ('K02', 'Obat Bebas Terbatas'),
    ('K03', 'Obat Keras'),
    ('K04', 'Alat Kesehatan');
-- ====================================
-- 3. DATA OBAT
-- ====================================

INSERT INTO obat
    (kode_obat, nama_obat, kode_kategori, satuan, harga_jual, stok_minimum)
VALUES
    ('O001', 'Paracetamol 500 mg', 'K01', 'Strip', 5000, 20),
    ('O002', 'Vitamin C', 'K01', 'Strip', 10000, 15),
    ('O003', 'Antasida DOEN', 'K01', 'Strip', 8000, 10),
    ('O004', 'Oralit', 'K01', 'Sachet', 3000, 20),
    ('O005', 'CTM 4 mg', 'K02', 'Strip', 6000, 10),
    ('O006', 'Ibuprofen 200 mg', 'K02', 'Strip', 12000, 15),
    ('O007', 'Amoxicillin 500 mg', 'K03', 'Strip', 15000, 10),
    ('O008', 'Amlodipine 5 mg', 'K03', 'Strip', 18000, 10),
    ('O009', 'Masker Medis', 'K04', 'Box', 25000, 5),
    ('O010', 'Termometer Digital', 'K04', 'Unit', 45000, 5);

-- ====================================
-- 4. DATA STOK
-- ====================================

INSERT INTO stok
    (kode_cabang, kode_obat, jumlah_stok)
SELECT
    c.kode_cabang,
    o.kode_obat,
    100
FROM cabang AS c
CROSS JOIN obat AS o;
-- ====================================
-- 5. SIMULASI STOK KRITIS
-- ====================================

UPDATE stok
SET jumlah_stok = 5
WHERE kode_cabang = 'C01'
AND kode_obat = 'O001';

UPDATE stok
SET jumlah_stok = 10
WHERE kode_cabang = 'C02'
AND kode_obat = 'O007';

UPDATE stok
SET jumlah_stok = 0
WHERE kode_cabang = 'C03'
AND kode_obat = 'O009';

UPDATE stok
SET jumlah_stok = 3
WHERE kode_cabang = 'C04'
AND kode_obat = 'O010';