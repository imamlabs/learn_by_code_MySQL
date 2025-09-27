-- Constraints & ALTER TABLE — solution.sql  -- komentar asli
USE w3school_lab;  -- memilih database aktif 'w3school_lab' untuk sesi ini

ALTER TABLE Products ADD CONSTRAINT chk_price_max CHECK (Price <= 1000);  -- constraint CHECK (MySQL 8+) untuk memvalidasi nilai kolom
ALTER TABLE Products RENAME COLUMN Unit TO PackageUnit;  -- mengubah struktur tabel (tambah/ubah/hapus kolom/constraint)
