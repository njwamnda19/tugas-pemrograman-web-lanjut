# TugasWeb2 - Backend

Backend PHP (PDO + MariaDB) untuk website company profile **PT Cakrawala
Teknologi Indonesia**. Meliputi:

- **`blog.php` / `blog-detail.php`** — daftar & detail artikel dari tabel
  `blog_posts` (sebelumnya hardcoded di `includes/data_blog.php`).
- **`kontak.php`** — form kontak yang sekarang benar-benar menyimpan pesan
  ke tabel `contact_messages` (sebelumnya hanya menampilkan pesan sukses
  palsu).

`index.php`, `tentang.php`, dan `layanan.php` sengaja tidak diubah karena
sudah sepenuhnya statis.

---

## 1. Struktur file baru

```
.
├── database.sql                       # Skema + seed data (jalankan sekali)
├── includes/
│   ├── db.php                         # Koneksi PDO + helper db()
│   ├── functions_blog.php             # Query artikel + slug + tanggal_id()
│   └── functions_contact.php          # save_message() + validate_contact_form()
├── blog.php                           # (diubah) baca dari DB
├── blog-detail.php                    # (diubah) baca dari DB, dukung ?id & ?slug
└── kontak.php                         # (diubah) simpan pesan ke DB
```

File yang dihapus:

- `includes/data_blog.php` — array hardcoded, sudah digantikan oleh tabel
  `blog_posts`.

---

## 2. Skema database

Dua tabel:

- **`blog_posts`** — `id`, `slug`, `judul`, `penulis`, `kategori`,
  `ringkasan`, `konten` (HTML), `tanggal`, `created_at`, `updated_at`.
- **`contact_messages`** — `id`, `nama`, `email`, `telepon`, `perusahaan`,
  `layanan`, `pesan`, `ip_address`, `created_at`.

`database.sql` sudah berisi *seed* untuk 6 artikel yang sebelumnya
hardcoded, sehingga `blog.php` langsung menampilkan isi yang sama dengan
sebelumnya.

---

## 3. Cara install

### Prasyarat

- PHP 8.x dengan ekstensi `pdo_mysql` (sudah tersedia di server ini).
- MariaDB 10.6+ atau MySQL 5.7+ (sudah berjalan di server ini).
- Apache2 dengan `mod_php` (sudah berjalan).

### Langkah

**a. Edit kredensial DB** di `includes/db.php`:

```php
define('DB_HOST', '127.0.0.1');
define('DB_NAME', 'tugasweb2');
define('DB_USER', 'root');      // ganti
define('DB_PASS', '');          // ganti
```

**b. Buat database & tabel**:

```bash
# login sebagai root MariaDB
sudo mysql -u root
```

```sql
SOURCE /home/rahim/apache2/html/tugasweb2/database.sql;
```

Atau satu baris dari shell:

```bash
sudo mysql -u root < /home/rahim/apache2/html/tugasweb2/database.sql
```

**c. Pastikan user DB punya akses.** Jika Anda membuat user khusus
(lebih aman dari `root`):

```sql
CREATE USER 'webapp'@'localhost' IDENTIFIED BY 'passwordKuat';
GRANT ALL PRIVILEGES ON tugasweb2.* TO 'webapp'@'localhost';
FLUSH PRIVILEGES;
```

Lalu sesuaikan `DB_USER` / `DB_PASS` di `includes/db.php`.

**d. Buka website**:

```
http://localhost/tugasweb2/
http://localhost/tugasweb2/blog.php
http://localhost/tugasweb2/kontak.php
```

---

## 4. Verifikasi cepat

```bash
# 1. Cek tidak ada error PHP saat load halaman
php -l includes/db.php
php -l includes/functions_blog.php
php -l includes/functions_contact.php
php -l blog.php
php -l blog-detail.php
php -l kontak.php

# 2. Cek koneksi DB langsung dari CLI
php -r "require 'includes/db.php'; var_dump(db()->query('SELECT COUNT(*) FROM blog_posts')->fetchColumn());"
# harusnya int(6)

# 3. Cek pesan kontak tersimpan
php -r "require 'includes/db.php'; var_dump(db()->query('SELECT COUNT(*) FROM contact_messages')->fetchColumn());"
```

---

## 5. Catatan keamanan

- **Input pengguna**: nama, email, perusahaan, telepon, dan pilihan
  layanan di-*escape* dengan `htmlspecialchars()`. Pesan di body artikel
  (`blog_posts.konten`) di-echo apa adanya karena field ini hanya diisi
  lewat SQL/admin. **Jika di kemudian hari ada input dari user biasa,
  wajib di-sanitize** (lihat juga poin 6).
- **SQL injection**: semua query yang menerima input memakai PDO
  *prepared statements*.
- **Validasi form kontak**: nama/email/pesan wajib; email divalidasi
  dengan `filter_var(FILTER_VALIDATE_EMAIL)`; telepon divalidasi dengan
  regex.
- **CSRF**: form publik kontak belum dipasang token CSRF (low-risk karena
  pesan hanya disimpan, bukan dieksekusi). Jika nanti ditambah admin
  panel, wajib pakai CSRF token.

---

## 6. Menambah / mengubah artikel

Karena tidak ada admin panel (sesuai permintaan), edit langsung lewat
SQL. Contoh menambah artikel baru:

```sql
INSERT INTO blog_posts (slug, judul, penulis, kategori, ringkasan, konten, tanggal)
VALUES (
  'artikel-baru-keren',
  'Judul Artikel Baru',
  'Nama Penulis',
  'Programming',
  'Ringkasan satu paragraf.',
  '<p>Konten artikel dalam HTML. Paragraf dipisah dengan tag &lt;p&gt;.</p>',
  '2026-06-24'
);
```

Slug boleh diketik manual atau otomatis dari judul lewat
`slugify('Judul Artikel Baru')` → `judul-artikel-baru`.

Mengubah:

```sql
UPDATE blog_posts
   SET judul = '...', konten = '...', updated_at = NOW()
 WHERE id = 3;
```

Menghapus:

```sql
DELETE FROM blog_posts WHERE id = 7;
```

---

## 7. Melihat pesan kontak

```sql
SELECT id, nama, email, telepon, perusahaan, layanan,
       LEFT(pesan, 80) AS ringkasan_pesan, created_at
  FROM contact_messages
 ORDER BY created_at DESC
 LIMIT 50;
```

Atau pantau lewat tail:

```bash
sudo mysql -u root tugasweb2 -e "SELECT id, nama, email, created_at FROM contact_messages ORDER BY id DESC LIMIT 10;"
```

---

## 8. Kembali ke versi statis (rollback)

Jika ingin mengembalikan ke array hardcoded lama:

```bash
git checkout HEAD -- blog.php blog-detail.php kontak.php
git checkout HEAD -- includes/data_blog.php
# hapus file backend baru
rm includes/db.php includes/functions_blog.php includes/functions_contact.php
```

Database bisa dibiarkan atau di-drop:

```sql
DROP DATABASE tugasweb2;
```
