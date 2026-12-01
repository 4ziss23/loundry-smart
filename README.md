# LAUNDRY SMART SYSTEM

Sistem manajemen laundry PHP Native + MySQL dengan empat role: Admin, Kasir, Petugas Laundry, dan Customer. UI menggunakan gaya utility-first Tailwind CSS Browser v4 serta stylesheet komponen khusus agar tampilan konsisten tanpa proses build di server hosting.

## Kebutuhan
- PHP 8.1+ (disarankan PHP 8.2) dengan PDO MySQL, Fileinfo, dan session aktif.
- MySQL 5.7+ / MariaDB 10.4+.
- Apache dengan `mod_rewrite` dan `.htaccess` aktif.
- Koneksi internet untuk memuat Tailwind Browser, Google Fonts, dan Lucide dari CDN. `assets/css/style.css` tetap menyediakan styling aplikasi.

## Instalasi localhost (XAMPP)
1. Salin folder `laundry-smart-system` ke `C:\xampp\htdocs\`.
2. Jalankan Apache dan MySQL dari XAMPP.
3. Buka `http://localhost/phpmyadmin` lalu impor `database/laundry_smart.sql`.
4. Buka `config/database.php`, sesuaikan host, nama database, username, dan password MySQL.
5. Pastikan folder `uploads/payments` dapat ditulisi oleh PHP.
6. Buka `http://localhost/laundry-smart-system/`.

## Akun demo
Semua akun demo menggunakan password: **password**.

| Role | Email |
|---|---|
| Admin | admin@laundry.test |
| Kasir | kasir@laundry.test |
| Petugas | petugas@laundry.test |
| Customer | customer@laundry.test |

Customer dapat membuat akun melalui halaman Daftar.

> Demi keamanan, ganti password akun demo dan informasi outlet setelah instalasi. Jangan gunakan kredensial demo pada website publik.

## Instalasi cPanel
1. Buat database MySQL dan user database melalui menu **MySQL Databases**. Berikan seluruh privileges pada user tersebut.
2. Buka **phpMyAdmin**, pilih database, lalu impor `database/laundry_smart.sql`.
3. Unggah isi folder proyek ke `public_html` atau subfolder yang diinginkan. Jika dipasang di subfolder, pertahankan struktur folder proyek.
4. Edit `config/database.php` dengan hostname, nama database, username, dan password dari cPanel. Biasanya nama database/user memiliki prefix akun cPanel.
5. Pilih PHP 8.1 atau lebih baru melalui **MultiPHP Manager**. Aktifkan `pdo_mysql` dan `fileinfo`.
6. Pastikan `uploads/payments` writable oleh PHP (umumnya permission 755; gunakan 775 hanya bila konfigurasi hosting mengharuskan).
7. Aktifkan SSL/HTTPS. Uji registrasi customer, pesanan, upload bukti, dan cetak nota.

## Alur utama
- Customer registrasi dan membuat pesanan online dengan berat perkiraan.
- Kasir melihat pesanan baru, menimbang dan mengonfirmasi berat aktual. Sistem menghitung tagihan dari harga layanan di database.
- Customer mengirim bukti transfer. Pembayaran tidak otomatis dianggap berhasil; Kasir wajib memeriksa dan mengonfirmasi.
- Petugas memperbarui status pengerjaan sesuai tahapan laundry.
- Nota dapat dicetak atau disimpan sebagai PDF melalui dialog cetak browser (pilih **Save as PDF**).
- Kasir dapat membuat transaksi langsung di outlet, dengan pelanggan terdaftar atau pelanggan baru.

## Catatan implementasi
- Semua query aplikasi menggunakan PDO prepared statements.
- Password disimpan menggunakan `password_hash()` dan diverifikasi dengan `password_verify()`.
- Form POST menggunakan token CSRF. Akses halaman dibatasi berdasarkan role.
- Customer hanya dapat mengakses pesanan yang terkait dengan akun sendiri.
- Bukti pembayaran dibatasi 2 MB dan hanya menerima JPG, PNG, atau PDF berdasarkan MIME type.
- `vendor/` disediakan sebagai direktori kompatibilitas struktur. Sistem tidak memerlukan Composer atau framework backend.
- PDF nota dibuat melalui fitur cetak browser agar shared hosting tidak memerlukan library PDF eksternal.
- Tailwind Browser v4 dimuat melalui CDN; tidak memerlukan Node.js pada runtime hosting. Untuk lingkungan tanpa internet, stylesheet komponen lokal tetap memuat tampilan inti, namun utility Tailwind CDN tidak tersedia.

## Keamanan sebelum produksi
- Hapus atau nonaktifkan akun demo, ganti seluruh password, dan gunakan HTTPS.
- Batasi akses cPanel/phpMyAdmin dan lakukan backup database berkala.
- Sesuaikan rekening transfer, kebijakan privasi, dan informasi outlet di dashboard Admin.
- Periksa konfigurasi `upload_max_filesize` serta `post_max_size` di hosting.
