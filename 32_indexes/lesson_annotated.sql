-- Indexes (CREATE INDEX / EXPLAIN) — lesson.sql  -- komentar asli
-- Jalankan file ini baris demi baris untuk memahami konsepnya.  -- komentar asli
USE w3school_lab;  -- memilih database aktif 'w3school_lab' untuk sesi ini

-- Buat index pada Products.Price untuk mempercepat filter berdasarkan harga  -- komentar asli
CREATE INDEX idx_products_price ON Products(Price);  -- membuat index untuk mempercepat pencarian/penyaringan

-- Cek dengan EXPLAIN (opsional saat punya akses)  -- komentar asli
EXPLAIN SELECT * FROM Products WHERE Price > 20;  -- sumber data: tabel/view berasal dari klausa FROM
