-- Membuat database baru dengan charset & collation yang umum dipakai
DROP DATABASE IF EXISTS db_lab;                               -- Hapus bila sudah ada untuk memulai dari awal
CREATE DATABASE db_lab                                        -- Buat database bernama 'db_lab'
  CHARACTER SET utf8mb4                                       -- Pilih charset modern yang mendukung emoji
  COLLATE utf8mb4_0900_ai_ci;                                 -- Collation default (case-insensitive)
USE db_lab;                                                   -- Aktifkan database ini untuk sesi selanjutnya

-- Cek daftar database (opsional, tidak bisa dieksekusi via redirect file)
-- SHOW DATABASES;                                            -- Melihat daftar DB
