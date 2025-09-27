-- CASE expression: membuat nilai terhitung kondisional  -- komentar asli
USE w3school_lab;  -- memilih database aktif 'w3school_lab' untuk sesi ini

SELECT ProductName, Price,  -- mengambil data (daftar kolom/ekspresi yang dipilih)
  CASE  -- ekspresi kondisional untuk menghasilkan nilai berbeda per kondisi
    WHEN Price < 15 THEN 'cheap'  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
    WHEN Price BETWEEN 15 AND 20 THEN 'medium'  -- cek apakah nilai berada dalam rentang inklusif
    ELSE 'expensive'  -- baris pernyataan SQL; konteks spesifik terlihat dari kata kunci/struktur
  END AS price_band  -- alias kolom/tabel untuk penamaan hasil yang lebih jelas
FROM Products  -- sumber data: tabel/view berasal dari klausa FROM
ORDER BY Price;  -- mengurutkan hasil (ASC/DESC)
