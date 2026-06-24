-- =====================================================================
-- TugasWeb2 - Database schema + seed data
-- Engine: MariaDB 10.6+ / MySQL 5.7+ (utf8mb4, InnoDB)
-- Usage:
--   mysql -u root -p < database.sql
-- or inside the MySQL/MariaDB client:
--   SOURCE /path/to/database.sql;
-- =====================================================================

CREATE DATABASE IF NOT EXISTS `tugasweb2`
    DEFAULT CHARACTER SET utf8mb4
    DEFAULT COLLATE utf8mb4_unicode_ci;

USE `tugasweb2`;

-- ---------------------------------------------------------------------
-- blog_posts : artikel blog yang tampil di blog.php dan blog-detail.php
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `blog_posts` (
    `id`         INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `slug`       VARCHAR(255) NOT NULL,
    `judul`      VARCHAR(255) NOT NULL,
    `penulis`    VARCHAR(100) NOT NULL,
    `kategori`   VARCHAR(100) NOT NULL,
    `ringkasan`  TEXT         NOT NULL,
    `konten`     LONGTEXT     NOT NULL,
    `tanggal`    DATE         NOT NULL,
    `created_at` TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_slug` (`slug`),
    KEY `idx_tanggal`  (`tanggal`),
    KEY `idx_kategori` (`kategori`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------------------------------------------------------------------
-- contact_messages : pesan dari form Hubungi Kami (kontak.php)
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `contact_messages` (
    `id`         INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `nama`       VARCHAR(150) NOT NULL,
    `email`      VARCHAR(150) NOT NULL,
    `telepon`    VARCHAR(30)  DEFAULT NULL,
    `perusahaan` VARCHAR(150) DEFAULT NULL,
    `layanan`    VARCHAR(50)  DEFAULT NULL,
    `pesan`      TEXT         NOT NULL,
    `ip_address` VARCHAR(45)  DEFAULT NULL,
    `created_at` TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    KEY `idx_created_at` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =====================================================================
-- Seed data: 6 artikel blog yang sebelumnya hardcoded di
-- includes/data_blog.php. Diimpor apa adanya.
-- =====================================================================
INSERT INTO `blog_posts`
    (`slug`, `judul`, `penulis`, `kategori`, `ringkasan`, `konten`, `tanggal`)
VALUES
(
    'tren-kecerdasan-buatan-di-tahun-2026',
    'Tren Kecerdasan Buatan di Tahun 2026',
    'Andi Wijaya',
    'Artificial Intelligence',
    'Artificial Intelligence atau AI kini bukan lagi sekadar teknologi masa depan. Di tahun 2026, AI sudah dipakai di berbagai industri, mulai dari kesehatan, pendidikan, hingga keuangan.',
    '<p>Artificial Intelligence atau AI kini bukan lagi sekadar teknologi masa depan. Di tahun 2026, AI sudah dipakai di berbagai industri, mulai dari kesehatan, pendidikan, hingga keuangan. Banyak perusahaan yang mulai menggunakan AI untuk mempercepat pekerjaan dan mengambil keputusan berdasarkan data.</p>
    <p>Salah satu tren terbesar adalah penggunaan generative AI untuk membantu pembuatan konten, desain, dan penulisan kode. Teknologi ini memungkinkan developer untuk bekerja lebih cepat, meskipun tetap dibutuhkan监督 manusia untuk memastikan hasilnya berkualitas.</p>
    <p>Selain itu, AI juga banyak digunakan di bidang kesehatan untuk mendiagnosa penyakit lebih awal. Dengan kemampuan menganalisa data medis dalam jumlah besar, AI bisa membantu dokter memberikan penanganan yang lebih tepat dan cepat kepada pasien.</p>
    <p>Di Indonesia sendiri, adopsi AI masih dalam tahap awal namun terus berkembang. Banyak startup lokal yang mulai mengintegrasikan AI ke dalam produk mereka. Pemerintah juga mendorong pengembangan AI melalui berbagai program pelatihan dan riset.</p>
    <p>Ke depan, AI diprediksi akan semakin terjangkau dan mudah diakses oleh pelaku usaha kecil dan menengah. Hal ini tentu akan membuka peluang baru bagi inovasi di berbagai sektor.</p>',
    '2026-06-15'
),
(
    'pentingnya-keamanan-siber-untuk-umkm',
    'Pentingnya Keamanan Siber untuk UMKM',
    'Siti Rahmawati',
    'Cybersecurity',
    'Keamanan siber bukan hanya urusan perusahaan besar. UMKM juga harus mulai sadar akan pentingnya melindungi data bisnis dan pelanggan dari ancaman digital.',
    '<p>Keamanan siber bukan hanya urusan perusahaan besar. UMKM juga harus mulai sadar akan pentingnya melindungi data bisnis dan pelanggan dari ancaman digital. Serangan siber seperti phishing, ransomware, dan pencurian data bisa menimpa siapa saja, termasuk usaha kecil.</p>
    <p>Satu langkah paling sederhana namun sering diabaikan adalah penggunaan password yang kuat. Banyak UMKM masih menggunakan password yang sama untuk semua akun, atau bahkan menuliskan password di tempat yang mudah terlihat. Hal ini sangat berisiko.</p>
    <p>Langkah penting lainnya adalah melakukan backup data secara rutin. Backup sebaiknya disimpan di lokasi yang berbeda, misalnya di cloud storage yang terpercaya. Dengan begitu, jika terjadi serangan ransomware, data penting masih bisa diselamatkan.</p>
    <p>Penggunaan two-factor authentication atau 2FA juga sangat disarankan. Dengan 2FA, meskipun password berhasil dicuri, pelaku tetap tidak bisa masuk ke akun tanpa kode verifikasi tambahan.</p>
    <p>Terakhir, edukasi kepada karyawan tentang bahaya phishing juga sangat penting. Banyak serangan siber bermula dari email atau pesan yang看上去 resmi namun sebenarnya jebakan.</p>',
    '2026-06-10'
),
(
    'memilih-bahasa-pemrograman-untuk-pemula',
    'Memilih Bahasa Pemrograman untuk Pemula',
    'Budi Santoso',
    'Programming',
    'Bagi yang baru mulai belajar coding, memilih bahasa pemrograman yang tepat adalah langkah awal yang penting. Berikut beberapa pertimbangan yang bisa membantu.',
    '<p>Bagi yang baru mulai belajar coding, memilih bahasa pemrograman yang tepat adalah langkah awal yang penting. Banyak pemula bingung harus mulai dari mana karena ada banyak sekali pilihan bahasa pemrograman yang tersedia saat ini.</p>
    <p>Python sering direkomendasikan untuk pemula karena sintaksnya yang sederhana dan mudah dibaca. Python juga punya komunitas yang besar dan banyak dokumentasi dalam bahasa Indonesia.</p>
    <p>Jika kamu tertarik dengan pengembangan web, JavaScript adalah pilihan yang tepat. Dengan JavaScript, kamu bisa membuat website interaktif baik di sisi front-end maupun back-end menggunakan Node.js.</p>
    <p>Untuk yang ingin masuk ke dunia mobile development, Kotlin (untuk Android) atau Swift (untuk iOS) bisa jadi pilihan. Namun untuk tahap belajar, Dart dengan framework Flutter juga populer karena bisa digunakan untuk dua platform sekaligus.</p>
    <p>Yang paling penting adalah konsistensi dalam belajar. Lebih baik memilih satu bahasa dan mendalaminya dibanding berpindah-pindah bahasa tanpa menguasai satu pun. Selamat belajar!</p>',
    '2026-06-05'
),
(
    'cloud-computing-solusi-efisiensi-untuk-bisnis-modern',
    'Cloud Computing: Solusi Efisiensi untuk Bisnis Modern',
    'Dewi Lestari',
    'Cloud',
    'Cloud computing telah mengubah cara perusahaan mengelola data dan aplikasi. Dengan cloud, bisnis bisa lebih fleksibel, efisien, dan hemat biaya operasional.',
    '<p>Cloud computing telah mengubah cara perusahaan mengelola data dan aplikasi. Dengan cloud, bisnis tidak perlu lagi membeli server fisik yang mahal dan merawatnya sendiri. Semua bisa dikelola melalui internet dengan biaya yang lebih terjangkau.</p>
    <p>Ada tiga model layanan cloud utama yang perlu dipahami, yaitu IaaS (Infrastructure as a Service), PaaS (Platform as a Service), dan SaaS (Software as a Service). Masing-masing punya kelebihan dan kekurangan tergantung kebutuhan bisnis.</p>
    <p>Beberapa penyedia cloud terbesar saat ini antara lain AWS dari Amazon, Microsoft Azure, dan Google Cloud Platform. Di Indonesia juga ada beberapa provider lokal yang menawarkan layanan cloud dengan harga lebih kompetitif.</p>
    <p>Satu keuntungan terbesar cloud computing adalah skalabilitas. Saat bisnis sedang ramai, kapasitas bisa ditambah dengan cepat. Begitu juga sebaliknya saat sedang sepi, kapasitas bisa dikurangi agar tidak bayar lebih.</p>
    <p>Namun, perpindahan ke cloud juga perlu perencanaan yang matang. Pastikan data sudah di-backup dengan baik dan pilih provider yang punya reputasi bagus dalam hal keamanan data.</p>',
    '2026-05-28'
),
(
    'internet-of-things-iot-dan-dampaknya-di-kehidupan-sehari-hari',
    'Internet of Things (IoT) dan Dampaknya di Kehidupan Sehari-hari',
    'Rian Pratama',
    'IoT',
    'IoT atau Internet of Things semakin sering kita jumpai dalam kehidupan sehari-hari. Dari smart home hingga smart city, teknologi ini membawa banyak kemudahan.',
    '<p>IoT atau Internet of Things semakin sering kita jumpai dalam kehidupan sehari-hari. Dari smart home hingga smart city, teknologi ini membawa banyak kemudahan dan efisiensi di berbagai aspek kehidupan.</p>
    <p>Di rumah, kita sudah banyak menggunakan perangkat IoT seperti smart TV, lampu pintar, dan smart door lock. Semua perangkat ini bisa dikontrol melalui smartphone, membuat hidup lebih praktis dan efisien.</p>
    <p>Di sektor industri, IoT digunakan untuk memantau mesin produksi secara real-time. Dengan sensor yang terpasang di mesin, perusahaan bisa tahu kapan mesin perlu diperbaiki sebelum terjadi kerusakan besar.</p>
    <p>Di bidang pertanian, IoT juga membantu petani memantau kondisi tanah dan cuaca secara otomatis. Dengan data yang akurat, petani bisa menentukan waktu yang tepat untuk menanam atau menyiram tanaman.</p>
    <p>Meskipun begitu, IoT juga punya tantangan, terutama soal keamanan dan privasi data. Semakin banyak perangkat yang terhubung ke internet, semakin besar pula potensi serangan siber. Oleh karena itu, penting bagi pengguna dan produsen untuk memperhatikan aspek keamanan sejak awal.</p>',
    '2026-05-20'
),
(
    'tips-meningkatkan-performa-website',
    'Tips Meningkatkan Performa Website',
    'Maya Anggraini',
    'Web Development',
    'Website yang lambat bisa membuat pengunjung pergi. Simak beberapa tips sederhana untuk meningkatkan performa website agar lebih cepat dan nyaman digunakan.',
    '<p>Website yang lambat bisa membuat pengunjung pergi sebelum halaman selesai dimuat. Berdasarkan berbagai riset, sebagian besar pengguna akan meninggalkan website yang loadingnya lebih dari 3 detik. Oleh karena itu, performa website adalah hal yang sangat penting.</p>
    <p>Tips pertama adalah mengoptimalkan ukuran gambar. Banyak website yang memuat gambar dengan ukuran terlalu besar tanpa perlu. Gunakan format gambar yang tepat seperti WebP dan kompres gambar sebelum diupload.</p>
    <p>Kedua, manfaatkan caching di browser. Dengan caching, file statis seperti CSS, JS, dan gambar tidak perlu diunduh ulang setiap kali pengunjung membuka halaman.</p>
    <p>Ketiga, gunakan Content Delivery Network (CDN) untuk mendistribusikan konten ke server yang lebih dekat dengan pengguna. Dengan begitu, waktu loading akan jauh lebih cepat terutama untuk pengunjung dari luar negeri.</p>
    <p>Keempat, minimalkan penggunaan plugin atau library yang tidak perlu. Semakin banyak script yang dimuat, semakin lama waktu loading halaman. Pilih plugin yang benar-benar dibutuhkan saja.</p>
    <p>Terakhir, lakukan pengujian performa secara berkala menggunakan tools seperti Google PageSpeed Insights atau GTmetrix. Dari situ kita bisa tahu bagian mana yang perlu diperbaiki.</p>',
    '2026-05-12'
);
