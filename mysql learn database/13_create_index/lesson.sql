USE db_lab;

-- Buat index untuk mempercepat pencarian berdasarkan Email
CREATE INDEX ix_customers_email ON Customers(Email);          -- Index biasa (non-unique)

-- Cek rencana eksekusi (opsional di CLI interaktif):
-- EXPLAIN SELECT * FROM Customers WHERE Email='unique@example.com';
