-- Users & Privileges (jalan sebagai root atau user admin)  -- komentar asli
-- *PERINGATAN*: Pada layanan terkelola mungkin tidak diizinkan membuat user.  -- komentar asli

-- Membuat user 'labuser' dengan password 'labpass', hanya dari localhost  -- komentar asli
CREATE USER IF NOT EXISTS 'labuser'@'localhost' IDENTIFIED BY 'labpass';  -- cek keberadaan baris dari subquery (true/false)

-- Beri hak SELECT pada database w3school_lab  -- komentar asli
GRANT SELECT ON w3school_lab.* TO 'labuser'@'localhost';  -- memberi hak akses (privileges) kepada user/role

-- Jika ingin semua hak:  -- komentar asli
-- GRANT ALL PRIVILEGES ON w3school_lab.* TO 'labuser'@'localhost';  -- komentar asli

-- Terapkan perubahan privilege  -- komentar asli
FLUSH PRIVILEGES;  -- memuat ulang tabel privilege agar perubahan GRANT/REVOKE berlaku
