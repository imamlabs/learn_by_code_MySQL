-- Views (CREATE VIEW / REPLACE / DROP) — solution.sql  -- komentar asli
USE w3school_lab;  -- memilih database aktif 'w3school_lab' untuk sesi ini

CREATE OR REPLACE VIEW v_customer_orders AS  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
SELECT c.CustomerName, o.OrderID, o.OrderDate  -- mengambil data (daftar kolom/ekspresi yang dipilih)
FROM Orders o JOIN Customers c ON c.CustomerID = o.CustomerID;  -- sumber data: tabel/view berasal dari klausa FROM
SELECT * FROM v_customer_orders ORDER BY CustomerName, OrderID;  -- mengambil data (daftar kolom/ekspresi yang dipilih)
