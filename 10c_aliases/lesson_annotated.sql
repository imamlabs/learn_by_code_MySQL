-- Aliases untuk kolom dan tabel (AS opsional)  -- komentar asli
USE w3school_lab;  -- memilih database aktif 'w3school_lab' untuk sesi ini

-- Alias kolom  -- komentar asli
SELECT CustomerName AS name, Country AS country FROM Customers;  -- mengambil data (daftar kolom/ekspresi yang dipilih)

-- Alias tabel mempersingkat penulisan JOIN  -- komentar asli
SELECT o.OrderID, c.CustomerName  -- mengambil data (daftar kolom/ekspresi yang dipilih)
FROM Orders AS o  -- sumber data: tabel/view berasal dari klausa FROM
JOIN Customers AS c ON c.CustomerID = o.CustomerID;  -- JOIN antar tabel
