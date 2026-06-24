<?php
require_once __DIR__ . '/includes/functions_blog.php';

// Terima ?id= atau ?slug=
$key  = $_GET['id'] ?? $_GET['slug'] ?? '';
$post = find_post((string) $key);

include __DIR__ . '/includes/header.php';
?>

<div class="content">
    <div class="container">
        <?php if ($post): ?>
            <div class="blog-detail">
                <h1><?php echo htmlspecialchars($post['judul']); ?></h1>
                <div class="blog-meta">
                    <?php echo tanggal_id($post['tanggal']); ?>
                    | oleh <?php echo htmlspecialchars($post['penulis']); ?>
                    | Kategori: <?php echo htmlspecialchars($post['kategori']); ?>
                </div>
                <div class="blog-content">
                    <?php
                    // Konten sudah berupa HTML yang disiapkan oleh penulis;
                    // oleh karena itu di-echo apa adanya (lihat README tentang risiko XSS).
                    echo $post['konten'];
                    ?>
                </div>
                <p style="margin-top:20px;"><a href="blog.php">&laquo; Kembali ke daftar blog</a></p>
            </div>
        <?php else: ?>
            <div class="blog-detail">
                <h1>Artikel Tidak Ditemukan</h1>
                <p>Maaf, artikel yang Anda cari tidak tersedia.</p>
                <p style="margin-top:15px;"><a href="blog.php">&laquo; Kembali ke daftar blog</a></p>
            </div>
        <?php endif; ?>
    </div>
</div>

<?php include __DIR__ . '/includes/footer.php'; ?>
