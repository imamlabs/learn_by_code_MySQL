SELECT DISTINCT c.Country, cat.CategoryName  -- mengambil data (daftar kolom/ekspresi yang dipilih)
FROM (SELECT DISTINCT Country FROM Customers) c  -- sumber data: tabel/view berasal dari klausa FROM
CROSS JOIN Categories cat  -- CROSS JOIN: kombinasi kartesius
ORDER BY c.Country, cat.CategoryName;  -- mengurutkan hasil (ASC/DESC)
