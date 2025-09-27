-- Membuat database latihan dan menggantinya sebagai default  -- komentar asli
DROP DATABASE IF EXISTS w3school_lab;     -- hapus jika ada agar clean start  menghapus database jika ada (berbahaya, lakukan dengan hati‑hati)
CREATE DATABASE w3school_lab CHARSET utf8mb4 COLLATE utf8mb4_0900_ai_ci;  -- buat db baru  membuat database baru; bisa disertai charset/collation
USE w3school_lab;                          -- gunakan db ini  memilih database aktif 'w3school_lab' untuk sesi ini
