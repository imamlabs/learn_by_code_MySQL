USE db_lab;

-- Membuat view ringkas untuk laporan order
DROP VIEW IF EXISTS v_order_summary;                           -- Bersihkan jika sudah ada
CREATE VIEW v_order_summary AS                                 -- Buat view baru
SELECT o.OrderID, o.OrderDate, c.CustomerName, o.TotalAmount   -- Kolom yang ingin ditampilkan
FROM Orders o JOIN Customers c ON c.CustomerID = o.CustomerID; -- Join agar ada nama customer

-- Menggunakan view seperti tabel biasa
SELECT * FROM v_order_summary ORDER BY OrderDate DESC LIMIT 5; -- Query terhadap view
