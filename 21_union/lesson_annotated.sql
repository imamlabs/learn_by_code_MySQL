-- UNION (distinct) dan UNION ALL (termasuk duplikat)  -- komentar asli
USE w3school_lab;  -- memilih database aktif 'w3school_lab' untuk sesi ini

-- Contoh: daftar semua negara yang muncul di Customers dan Suppliers  -- komentar asli
SELECT Country FROM Customers  -- mengambil data (daftar kolom/ekspresi yang dipilih)
UNION        -- duplikat dihapus  menggabungkan hasil query (menghapus duplikat)
SELECT Country FROM Suppliers  -- mengambil data (daftar kolom/ekspresi yang dipilih)
ORDER BY Country;  -- mengurutkan hasil (ASC/DESC)

-- UNION ALL mempertahankan duplikat  -- komentar asli
SELECT Country FROM Customers  -- mengambil data (daftar kolom/ekspresi yang dipilih)
UNION ALL  -- bandingkan terhadap banyak nilai: ANY (ada satu cocok) / ALL (semua harus terpenuhi)
SELECT Country FROM Suppliers;  -- mengambil data (daftar kolom/ekspresi yang dipilih)
