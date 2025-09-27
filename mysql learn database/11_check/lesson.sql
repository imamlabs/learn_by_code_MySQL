USE db_lab;

-- Kolom TotalAmount di Orders sudah diberi CHECK (>=0) setelah rename di 05_alter_table.
-- Tambahkan CHECK lain: Status hanya boleh 'NEW', 'PAID', 'VOID'
ALTER TABLE Orders
  ADD CONSTRAINT chk_status CHECK (Status IN ('NEW','PAID','VOID'));
