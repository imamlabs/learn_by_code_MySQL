-- Indexes (CREATE INDEX / EXPLAIN) — solution.sql  -- komentar asli
USE w3school_lab;  -- memilih database aktif 'w3school_lab' untuk sesi ini

CREATE INDEX idx_od_product_qty ON OrderDetails(ProductID, Quantity);  -- membuat index untuk mempercepat pencarian/penyaringan
