SELECT ProductName, Price  -- mengambil data (daftar kolom/ekspresi yang dipilih)
FROM Products  -- sumber data: tabel/view berasal dari klausa FROM
WHERE Price < ALL (  -- memfilter baris berdasarkan kondisi
  SELECT Price FROM Products p JOIN Categories c ON c.CategoryID=p.CategoryID WHERE c.CategoryName='Confections'  -- mengambil data (daftar kolom/ekspresi yang dipilih)
);  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
