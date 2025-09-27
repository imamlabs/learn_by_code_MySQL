SELECT o.OrderID,  -- mengambil data (daftar kolom/ekspresi yang dipilih)
  CASE  -- ekspresi kondisional untuk menghasilkan nilai berbeda per kondisi
    WHEN SUM(od.Quantity) < 5 THEN 'small'  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
    WHEN SUM(od.Quantity) BETWEEN 5 AND 10 THEN 'medium'  -- cek apakah nilai berada dalam rentang inklusif
    ELSE 'large'  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
  END AS size  -- alias kolom/tabel untuk penamaan hasil yang lebih jelas
FROM Orders o  -- sumber data: tabel/view berasal dari klausa FROM
JOIN OrderDetails od ON od.OrderID = o.OrderID  -- JOIN antar tabel
GROUP BY o.OrderID;  -- mengelompokkan baris untuk agregasi (COUNT/SUM/AVG/dst.)
