<?php
require_once __DIR__ . '/includes/functions_contact.php';

$form_state = [
    'submitted' => false,
    'ok'        => false,
    'errors'    => [],
    'data'      => [],
];

if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['kirim'])) {
    $form_state['submitted'] = true;
    $result = validate_contact_form($_POST);
    $form_state['errors'] = $result['errors'];
    $form_state['data']   = $result['data'];

    if ($result['ok']) {
        save_message($result['data']);
        $form_state['ok'] = true;
        // Kosongkan kembali nilai form setelah sukses
        $form_state['data'] = array_map(static fn () => '', $form_state['data']);
    }
}

include __DIR__ . '/includes/header.php';
?>

<div class="content">
    <div class="container">
        <h1 class="page-title">Hubungi Kami</h1>

        <div class="info-box">
            <h3>Informasi Kontak</h3>
            <p><strong>Alamat:</strong> Jl. Sudirman No. 88, Jakarta Selatan, Indonesia</p>
            <p><strong>Telepon:</strong> (021) 555-8899</p>
            <p><strong>Email:</strong> info@cakrawalatech.co.id</p>
            <p><strong>WhatsApp:</strong> 0812-1234-5678</p>
            <p><strong>Jam Operasional:</strong> Senin - Jumat, 09.00 - 17.00 WIB</p>
        </div>

        <div class="section">
            <h2>Pertanyaan yang Sering Diajukan (FAQ)</h2>

            <div class="faq-item">
                <div class="faq-question">Apakah konsultasi awal gratis?</div>
                <div class="faq-answer">Ya, konsultasi awal tidak dipungut biaya. Anda bisa menghubungi kami melalui form di bawah ini atau langsung via telepon untuk mendiskusikan kebutuhan Anda.</div>
            </div>

            <div class="faq-item">
                <div class="faq-question">Berapa lama proses pengerjaan sebuah proyek?</div>
                <div class="faq-answer">Durasi pengerjaan tergantung dari kompleksitas proyek. Untuk website company profile biasanya 2-4 minggu, sedangkan aplikasi mobile sekitar 2-4 bulan. Detail waktu akan kami sampaikan setelah konsultasi.</div>
            </div>

            <div class="faq-item">
                <div class="faq-question">Apakah ada garansi setelah proyek selesai?</div>
                <div class="faq-answer">Tentu. Kami memberikan garansi maintenance gratis selama 30 hari setelah proyek交付. Selain itu, tersedia juga paket maintenance bulanan atau tahunan untuk dukungan jangka panjang.</div>
            </div>

            <div class="faq-item">
                <div class="faq-question">Apakah bisa request teknologi atau bahasa pemrograman tertentu?</div>
                <div class="faq-answer">Bisa. Kami fleksibel dan terbiasa bekerja dengan berbagai teknologi seperti PHP, JavaScript, Python, Java, dan lain-lain. Silakan sampaikan preferensi Anda saat konsultasi.</div>
            </div>

            <div class="faq-item">
                <div class="faq-question">Bagaimana sistem pembayaran?</div>
                <div class="faq-answer">Pembayaran dilakukan secara bertahap sesuai milestone proyek. Biasanya sistemnya 30% di awal sebagai uang muka, 40% di tengah pengerjaan, dan 30% saat proyek selesai.</div>
            </div>

            <div class="faq-item">
                <div class="faq-question">Apakah source code menjadi milik klien?</div>
                <div class="faq-answer">Ya, setelah proyek selesai dan pembayaran lunas, seluruh source code dan hak cipta menjadi milik klien sepenuhnya.</div>
            </div>

            <div class="faq-item">
                <div class="faq-question">Apakah melayani klien dari luar Jakarta?</div>
                <div class="faq-answer">Tentu. Kami melayani klien dari seluruh Indonesia. Untuk komunikasi dan koordinasi kami menggunakan tools online seperti Zoom, Slack, dan email. Pertemuan tatap muka bisa diatur jika diperlukan.</div>
            </div>
        </div>

        <div class="section">
            <h2>Kirim Pesan</h2>

            <div class="form-info">
                Silakan isi form di bawah ini untuk menghubungi kami. Tim kami akan membalas pesan Anda dalam 1x24 jam pada hari kerja.
            </div>

            <?php if ($form_state['submitted'] && $form_state['ok']): ?>
                <div class="form-info" style="margin-top:20px; background:#d4edda; border-left-color:#28a745;">
                    Terima kasih! Pesan Anda telah kami terima dan tersimpan di database. Tim kami akan segera menghubungi Anda.
                </div>
            <?php elseif ($form_state['submitted'] && !empty($form_state['errors'])): ?>
                <div class="form-info" style="margin-top:20px; background:#f8d7da; border-left-color:#dc3545;">
                    <strong>Pesan gagal dikirim:</strong>
                    <ul style="margin:8px 0 0 20px;">
                        <?php foreach ($form_state['errors'] as $err): ?>
                            <li><?php echo htmlspecialchars($err); ?></li>
                        <?php endforeach; ?>
                    </ul>
                </div>
            <?php endif; ?>

            <form class="contact-form" method="post" action="">
                <div class="form-group">
                    <label for="nama">Nama Lengkap *</label>
                    <input type="text" id="nama" name="nama" required
                           value="<?php echo htmlspecialchars((string) ($form_state['data']['nama'] ?? '')); ?>">
                </div>

                <div class="form-group">
                    <label for="email">Email *</label>
                    <input type="email" id="email" name="email" required
                           value="<?php echo htmlspecialchars((string) ($form_state['data']['email'] ?? '')); ?>">
                </div>

                <div class="form-group">
                    <label for="telepon">Nomor Telepon</label>
                    <input type="text" id="telepon" name="telepon"
                           value="<?php echo htmlspecialchars((string) ($form_state['data']['telepon'] ?? '')); ?>">
                </div>

                <div class="form-group">
                    <label for="perusahaan">Nama Perusahaan</label>
                    <input type="text" id="perusahaan" name="perusahaan"
                           value="<?php echo htmlspecialchars((string) ($form_state['data']['perusahaan'] ?? '')); ?>">
                </div>

                <div class="form-group">
                    <label for="layanan">Layanan yang Diminati</label>
                    <select id="layanan" name="layanan">
                        <option value="">-- Pilih Layanan --</option>
                        <?php
                        $opsi_layanan = [
                            'website'     => 'Pengembangan Website',
                            'mobile'      => 'Pengembangan Aplikasi Mobile',
                            'konsultasi'  => 'Konsultasi IT',
                            'security'    => 'Keamanan Siber',
                            'cloud'       => 'Cloud Computing',
                            'maintenance' => 'Maintenance & Support',
                            'lainnya'     => 'Lainnya',
                        ];
                        $selected = (string) ($form_state['data']['layanan'] ?? '');
                        foreach ($opsi_layanan as $val => $label):
                            $sel = ($val === $selected) ? ' selected' : '';
                        ?>
                            <option value="<?php echo htmlspecialchars($val); ?>"<?php echo $sel; ?>>
                                <?php echo htmlspecialchars($label); ?>
                            </option>
                        <?php endforeach; ?>
                    </select>
                </div>

                <div class="form-group">
                    <label for="pesan">Pesan *</label>
                    <textarea id="pesan" name="pesan" required><?php echo htmlspecialchars((string) ($form_state['data']['pesan'] ?? '')); ?></textarea>
                </div>

                <button type="submit" name="kirim" class="btn">Kirim Pesan</button>
            </form>
        </div>
    </div>
</div>

<?php include __DIR__ . '/includes/footer.php'; ?>
