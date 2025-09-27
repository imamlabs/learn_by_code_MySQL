-- Views (CREATE VIEW / REPLACE / DROP) — lesson.sql  -- komentar asli
-- Jalankan file ini baris demi baris untuk memahami konsepnya.  -- komentar asli
USE w3school_lab;  -- memilih database aktif 'w3school_lab' untuk sesi ini

-- Buat view ringkas penjualan per order detail  -- komentar asli
DROP VIEW IF EXISTS v_order_items;  -- cek keberadaan baris dari subquery (true/false)
CREATE VIEW v_order_items AS  -- membuat view (query tersimpan) yang bisa diperlakukan seperti tabel baca
SELECT od.OrderID, p.ProductName, od.Quantity, p.Price, (od.Quantity * p.Price) AS LineTotal  -- mengambil data (daftar kolom/ekspresi yang dipilih)
FROM OrderDetails od  -- sumber data: tabel/view berasal dari klausa FROM
JOIN Products p ON p.ProductID = od.ProductID;  -- JOIN antar tabel

-- Gunakan view seperti tabel  -- komentar asli
SELECT * FROM v_order_items ORDER BY OrderID LIMIT 5;  -- mengambil data (daftar kolom/ekspresi yang dipilih)
