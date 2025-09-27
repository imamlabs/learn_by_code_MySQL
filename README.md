# MySQL — Learning by Code (W3Schools-style)

Semua materi disajikan sebagai skrip **.sql** yang bisa langsung dieksekusi.
Setiap file berisi komentar `-- ...` yang menjelaskan *setiap langkah*, plus **latihan** dan **solusi**.

## Cara Menjalankan (pilih salah satu)

### Opsi A: MySQL di Docker (direkomendasikan)
```bash
docker run --name mysql-lab -e MYSQL_ROOT_PASSWORD=root -p 3306:3306 -d mysql:8
# tunggu ±10 detik sampai siap
mysql -h 127.0.0.1 -P 3306 -u root -proot < 00_seed/00_create_database.sql
mysql -h 127.0.0.1 -P 3306 -u root -proot < 00_seed/01_schema.sql
mysql -h 127.0.0.1 -P 3306 -u root -proot < 00_seed/02_sample_data.sql
```

### Opsi B: MySQL lokal
```bash
# sesuaikan user/password Anda
mysql -u root -p < 00_seed/00_create_database.sql
mysql -u root -p < 00_seed/01_schema.sql
mysql -u root -p < 00_seed/02_sample_data.sql
```

## Alur Belajar
1. Jalankan **seed** di atas.
2. Ikuti urutan folder **10_xxx** untuk materi dasar → lanjut **20_xxx** join/aggregate → **30_xxx** subquery/view/index → **40_xxx** transaksi/privileges.
3. Untuk setiap topik:
   - Jalankan file `lesson.sql` (baca komentarnya).
   - Kerjakan `exercise.sql` (ada TODO).
   - Cek `solution.sql` jika perlu.

> Semua skrip memakai database **w3school_lab**.
