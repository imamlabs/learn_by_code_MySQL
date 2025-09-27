-- ANY dan ALL untuk membandingkan terhadap subquery yang menghasilkan banyak nilai  -- komentar asli
USE w3school_lab;  -- memilih database aktif 'w3school_lab' untuk sesi ini

-- Produk yang harganya > MIN harga kategori 'Condiments' (ANY setara > ANY(...))  -- komentar asli
SELECT ProductName, Price  -- mengambil data (daftar kolom/ekspresi yang dipilih)
FROM Products  -- sumber data: tabel/view berasal dari klausa FROM
WHERE Price > ANY (SELECT Price FROM Products p JOIN Categories c ON c.CategoryID=p.CategoryID WHERE c.CategoryName='Condiments');  -- sumber data: tabel/view berasal dari klausa FROM

-- Produk yang harganya > SEMUA harga kategori 'Beverages' (ALL)  -- komentar asli
SELECT ProductName, Price  -- mengambil data (daftar kolom/ekspresi yang dipilih)
FROM Products  -- sumber data: tabel/view berasal dari klausa FROM
WHERE Price > ALL (SELECT Price FROM Products p JOIN Categories c ON c.CategoryID=p.CategoryID WHERE c.CategoryName='Beverages');  -- sumber data: tabel/view berasal dari klausa FROM
