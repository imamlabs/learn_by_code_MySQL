-- SELF JOIN: menggabungkan tabel dengan dirinya sendiri  -- komentar asli
USE w3school_lab;  -- memilih database aktif 'w3school_lab' untuk sesi ini

-- Pasangkan pelanggan yang berada di kota yang sama (tanpa menduplikasi pasangan A-B dan B-A)  -- komentar asli
SELECT a.CustomerName AS name1, b.CustomerName AS name2, a.City  -- mengambil data (daftar kolom/ekspresi yang dipilih)
FROM Customers a  -- sumber data: tabel/view berasal dari klausa FROM
JOIN Customers b ON a.City = b.City AND a.CustomerID < b.CustomerID  -- JOIN antar tabel
WHERE a.City IS NOT NULL  -- memfilter baris berdasarkan kondisi
ORDER BY a.City, name1, name2;  -- mengurutkan hasil (ASC/DESC)
