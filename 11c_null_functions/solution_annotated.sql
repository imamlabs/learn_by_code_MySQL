SELECT CustomerName, COALESCE(ContactName, CustomerName) AS Contact  -- mengambil data (daftar kolom/ekspresi yang dipilih)
FROM Customers;  -- sumber data: tabel/view berasal dari klausa FROM
