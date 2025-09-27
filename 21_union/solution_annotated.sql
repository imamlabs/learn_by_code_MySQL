SELECT ProductName AS name FROM Products  -- mengambil data (daftar kolom/ekspresi yang dipilih)
UNION ALL  -- bandingkan terhadap banyak nilai: ANY (ada satu cocok) / ALL (semua harus terpenuhi)
SELECT CategoryName AS name FROM Categories;  -- mengambil data (daftar kolom/ekspresi yang dipilih)
