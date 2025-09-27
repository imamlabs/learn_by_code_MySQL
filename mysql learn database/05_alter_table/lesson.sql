USE db_lab;

-- Tambah kolom baru
ALTER TABLE Customers ADD COLUMN PostalCode VARCHAR(20);      -- Menambahkan kolom di akhir definisi

-- Ubah tipe kolom
ALTER TABLE Customers MODIFY COLUMN City VARCHAR(80);         -- Mengubah tipe/ukuran kolom

-- Ganti nama kolom
ALTER TABLE Customers RENAME COLUMN PostalCode TO ZipCode;    -- Mengganti nama kolom

-- Tambah kolom dengan posisi tertentu (opsional)
ALTER TABLE Customers ADD COLUMN Country VARCHAR(50) AFTER City; -- Menempatkan setelah kolom City

-- Hapus kolom
ALTER TABLE Customers DROP COLUMN Country;                    -- Menghapus kolom
