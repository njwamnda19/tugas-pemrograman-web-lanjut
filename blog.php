<?php
require_once __DIR__ . '/includes/functions_blog.php';

$posts = get_all_posts();

include __DIR__ . '/includes/header.php';
?>

<div class="content">
    <div class="container">
        <h1 class="page-title">Blog & Berita Teknologi</h1>
        <p style="margin-bottom:25px;">Temukan berbagai artikel menarik seputar dunia teknologi yang kami sajikan untuk Anda.</p>

        <div class="blog-list">
            <?php if (empty($posts)): ?>
                <p>Belum ada artikel yang dipublikasikan.</p>
            <?php else: ?>
                <?php foreach ($posts as $post): ?>
                    <div class="blog-item">
                        <h3>
                            <a href="blog-detail.php?id=<?php echo (int) $post['id']; ?>">
                                <?php echo htmlspecialchars($post['judul']); ?>
                            </a>
                        </h3>
                        <div class="blog-meta">
                            <?php echo tanggal_id($post['tanggal']); ?>
                            | oleh <?php echo htmlspecialchars($post['penulis']); ?>
                            | Kategori: <?php echo htmlspecialchars($post['kategori']); ?>
                        </div>
                        <p><?php echo htmlspecialchars($post['ringkasan']); ?></p>
                        <a href="blog-detail.php?id=<?php echo (int) $post['id']; ?>" class="read-more">Baca selengkapnya &raquo;</a>
                    </div>
                <?php endforeach; ?>
            <?php endif; ?>
        </div>
    </div>
</div>

<?php include __DIR__ . '/includes/footer.php'; ?>
