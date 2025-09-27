USE db_lab;

-- MySQL memiliki tipe: DATE, DATETIME, TIMESTAMP, TIME.
-- Fungsi tanggal waktu umum:
SELECT CURRENT_DATE() AS today, CURRENT_TIME() AS now_time, CURRENT_TIMESTAMP() AS now_ts; -- tanggal, waktu, timestamp kini
SELECT DATE_ADD(CURRENT_DATE(), INTERVAL 7 DAY) AS next_week;   -- tambah interval
SELECT DATEDIFF('2024-12-31','2024-01-01') AS days_2024;       -- selisih hari
SELECT DATE_FORMAT('2024-03-01','%Y-%m') AS ym;                 -- format output
