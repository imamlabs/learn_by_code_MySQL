SELECT p1.ProductName AS p1, p2.ProductName AS p2, p1.SupplierID  -- mengambil data (daftar kolom/ekspresi yang dipilih)
FROM Products p1  -- sumber data: tabel/view berasal dari klausa FROM
JOIN Products p2 ON p1.SupplierID = p2.SupplierID AND p1.ProductID < p2.ProductID  -- JOIN antar tabel
ORDER BY p1.SupplierID, p1.ProductName, p2.ProductName;  -- mengurutkan hasil (ASC/DESC)
