-- a)  -- komentar asli
CREATE USER IF NOT EXISTS 'report'@'%' IDENTIFIED BY 'reportpass';  -- cek keberadaan baris dari subquery (true/false)
GRANT SELECT ON w3school_lab.v_customer_orders TO 'report'@'%';  -- memberi hak akses (privileges) kepada user/role

-- b)  -- komentar asli
REVOKE SELECT ON w3school_lab.v_customer_orders FROM 'report'@'%';  -- sumber data: tabel/view berasal dari klausa FROM
