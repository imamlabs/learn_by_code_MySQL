-- Constraints & ALTER TABLE — lesson.sql  -- komentar asli
-- Jalankan file ini baris demi baris untuk memahami konsepnya.  -- komentar asli
USE w3school_lab;  -- memilih database aktif 'w3school_lab' untuk sesi ini

-- Tambahkan kolom Email pada Customers (UNIQUE)  -- komentar asli
ALTER TABLE Customers ADD COLUMN Email VARCHAR(120) UNIQUE;  -- constraint nilai harus unik pada kolom ini

-- Ubah tipe kolom Phone pada Shippers  -- komentar asli
ALTER TABLE Shippers ADD COLUMN Country VARCHAR(50);  -- mengubah struktur tabel (tambah/ubah/hapus kolom/constraint)
