import 'package:flutter/material.dart';
import '../utils/colors.dart';

class LayananHargaScreen extends StatelessWidget {
  final ValueChanged<int>? onTabSelected;
  const LayananHargaScreen({super.key, this.onTabSelected});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero section
            _buildHeroSection(context),

            const SizedBox(height: 24),

            // Packages section
            _buildPackagesSection(context),

            const SizedBox(height: 28),

            // Eco-Tech Features
            _buildEcoTechSection(context),

            const SizedBox(height: 28),

            // Workflow section
            _buildWorkflowSection(context),

            const SizedBox(height: 28),

            // FAQ section
            _buildFAQSection(context),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroSection(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.primaryDark, Color(0xFF1E3A8A)],
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.accent.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.accent.withOpacity(0.4)),
            ),
            child: const Text(
              'HARGA TRANSPARAN',
              style: TextStyle(
                color: AppColors.accent,
                fontSize: 10,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.5,
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Layanan & Harga',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Layanan Bersih Bumi: Tanpa Kompromi. Kami menawarkan pengelolaan sampah profesional dengan harga transparan, adil, dan terjangkau untuk seluruh warga Manonjaya.',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 12.5,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 20),

          // Guarantee Card (Glassmorphism feel)
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.08),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white.withOpacity(0.1)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Garansi Adil & Transparan',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 12),
                _buildGuaranteeItem('Tarif Sesuai Volume'),
                _buildGuaranteeItem('Nego Sampah Terurai'),
                _buildGuaranteeItem('Tanpa Biaya Tersembunyi'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGuaranteeItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        children: [
          const Icon(Icons.check_circle_outline, color: AppColors.accent, size: 16),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 11,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPackagesSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.08),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                'PAKET HARGA',
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 9,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.0,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Center(
            child: Text(
              'Tarif Adil & Sesuai Kesepakatan Bersama',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryDark,
              ),
            ),
          ),
          const SizedBox(height: 6),
          const Center(
            child: Text(
              'Pilih kategori yang paling sesuai dengan kebutuhan penjemputan harian Anda.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 11,
                color: AppColors.textGray,
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Package 1: Rumah Tangga (Highlighted Blue Gradient)
          _buildPackageCard(
            context,
            title: 'Rumah Tangga',
            price: 'Rp 20K - 30K',
            priceLabel: 'Mulai Tarif Warga',
            period: ' / bulan',
            tag: 'REKOMENDASI WARGA',
            tagColor: AppColors.primary,
            icon: Icons.home_outlined,
            subtitle: 'Disesuaikan kondisi ekonomi & volume sampah KK warga.',
            features: [
              'Penjemputan 2x Seminggu',
              'QR Code Pagar Aktif',
              'Notifikasi WhatsApp',
              'Bebas Biaya Registrasi',
            ],
            buttonText: 'Sepakati Tarif Warga',
            isHighlighted: true,
          ),

          const SizedBox(height: 16),

          // Package 2: Instansi / Kantor (White Background)
          _buildPackageCard(
            context,
            title: 'Instansi / Kantor',
            price: 'Nego',
            priceLabel: 'Survei Tarif Kirim',
            period: ' / kesepakatan',
            tag: 'VOLUME BESAR',
            tagColor: AppColors.primary,
            icon: Icons.business_outlined,
            subtitle: 'Untuk sekolah, ruko, kantor & volume besar.',
            features: [
              'Penjemputan 2x Seminggu',
              'Laporan Neraca Bulanan',
              'Prioritas CS & Penagihan',
              'Bebas Batasan Volume',
            ],
            buttonText: 'Hubungi CS / Nego Tarif',
            isHighlighted: false,
          ),

          const SizedBox(height: 16),

          // Package 3: Toko / UMKM (White Background)
          _buildPackageCard(
            context,
            title: 'Toko / UMKM',
            price: 'Rp 35K - 50K',
            priceLabel: 'Mulai Tarif Toko',
            period: ' / bulan',
            tag: 'PELAKU USAHA',
            tagColor: AppColors.primary,
            icon: Icons.storefront_outlined,
            subtitle: 'Ideal untuk warung, ruko, & pelaku UMKM.',
            features: [
              'Pengangkutan 3x Seminggu',
              'QR Code Pagar Aktif',
              'Notifikasi WhatsApp',
              'Dukungan Publikasi Warga',
            ],
            buttonText: 'Sepakati Tarif Toko',
            isHighlighted: false,
          ),
        ],
      ),
    );
  }

  Widget _buildPackageCard(
    BuildContext context, {
    required String title,
    required String price,
    required String priceLabel,
    required String period,
    required String tag,
    required Color tagColor,
    required IconData icon,
    required String subtitle,
    required List<String> features,
    required String buttonText,
    required bool isHighlighted,
  }) {
    final Color cardTextColor = isHighlighted ? Colors.white : AppColors.textDark;
    final Color cardSubtextColor = isHighlighted ? Colors.white70 : AppColors.textGray;
    final Color bulletColor = isHighlighted ? Colors.white : AppColors.primary;

    return Card(
      elevation: isHighlighted ? 6 : 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      clipBehavior: Clip.antiAlias,
      child: Container(
        decoration: isHighlighted
            ? const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [AppColors.primaryDark, Color(0xFF1E3A8A)],
                ),
              )
            : const BoxDecoration(
                color: Colors.white,
              ),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: isHighlighted ? Colors.white.withOpacity(0.2) : tagColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    tag,
                    style: TextStyle(
                      color: isHighlighted ? Colors.white : tagColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 9,
                    ),
                  ),
                ),
                Icon(
                  icon,
                  color: isHighlighted ? Colors.white70 : AppColors.primary,
                  size: 20,
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: cardTextColor,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: TextStyle(
                fontSize: 11,
                color: cardSubtextColor,
                height: 1.35,
              ),
            ),
            const SizedBox(height: 14),
            
            // Price container band
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: isHighlighted 
                    ? Colors.white.withOpacity(0.1) 
                    : AppColors.primary.withOpacity(0.04),
                borderRadius: BorderRadius.circular(10),
                border: isHighlighted
                    ? Border.all(color: Colors.white.withOpacity(0.15))
                    : Border.all(color: AppColors.primary.withOpacity(0.1)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    priceLabel.toUpperCase(),
                    style: TextStyle(
                      fontSize: 8,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                      color: isHighlighted ? Colors.white70 : AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    textBaseline: TextBaseline.alphabetic,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    children: [
                      Text(
                        price,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                          color: isHighlighted ? const Color(0xFF10B981) : AppColors.primary,
                        ),
                      ),
                      Text(
                        period,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: isHighlighted ? Colors.white70 : AppColors.primaryDark,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 14),
            ...features.map((f) => Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: Row(
                    children: [
                      Icon(Icons.check, color: bulletColor, size: 16),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          f,
                          style: TextStyle(fontSize: 12, color: cardTextColor),
                        ),
                      ),
                    ],
                  ),
                )),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => _showTariffAgreementForm(context, title, price),
              style: ElevatedButton.styleFrom(
                backgroundColor: isHighlighted ? Colors.white : AppColors.primary,
                foregroundColor: isHighlighted ? AppColors.primaryDark : Colors.white,
                minimumSize: const Size(double.infinity, 44),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(22),
                ),
                elevation: isHighlighted ? 2 : 0,
              ),
              child: Text(
                buttonText,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEcoTechSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.08),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                'FITUR UNGGULAN',
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 9,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.0,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Center(
            child: Text(
              'Fasilitas & Teknologi Eco-Tech Bersih Bumi',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryDark,
              ),
            ),
          ),
          const SizedBox(height: 6),
          const Center(
            child: Text(
              'Teknologi ramah warga untuk pengelolaan sampah yang sangat mudah dipahami, praktis, transparan, dan bebas report di Desa Manonjaya.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 11,
                color: AppColors.textGray,
                height: 1.4,
              ),
            ),
          ),
          const SizedBox(height: 20),

          // 4 Core Interactive Features List
          _buildFeatureItem(
            num: '1',
            title: 'Penjemputan & Pemilahan',
            desc: 'Sampah rutin dijemput 2-3x seminggu. Cukup letakkan wadah Organik (Hijau) & Anorganik (Kuning).',
            isCompleteBadge: true,
            tag: null,
          ),
          const SizedBox(height: 12),
          _buildFeatureItem(
            num: '2',
            title: 'Stiker QR Pagar Pintar',
            desc: 'Setiap rumah dipasang stiker QR unik. Petugas akan scan via HP untuk notifikasi pengangkutan realtime.',
            isCompleteBadge: false,
            tag: 'BARU',
          ),
          const SizedBox(height: 12),
          _buildFeatureItem(
            num: '3',
            title: 'Pilihan Lokasi Jemput',
            desc: 'Bisa pilih jemput langsung depan rumah atau di check-point khusus untuk jalan yang sempit.',
            isCompleteBadge: false,
            tag: 'BARU',
          ),
          const SizedBox(height: 12),
          _buildFeatureItem(
            num: '4',
            title: 'Pengaduan, Aspirasi & Ide',
            desc: 'Laporkan kendala penjemputan, kirim saran perbaikan, atau ajukan ide kreatif langsung dari dashboard.',
            isCompleteBadge: false,
            tag: 'BARU',
          ),
          
          const SizedBox(height: 24),

          // Custom Desktop Browser Mockup
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFF0F172A),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.white.withOpacity(0.12)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Browser Top Bar (mockup)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: Row(
                    children: [
                      // Red, Yellow, Green dots
                      Container(width: 8, height: 8, decoration: const BoxDecoration(color: Color(0xFFEF4444), shape: BoxShape.circle)),
                      const SizedBox(width: 4),
                      Container(width: 8, height: 8, decoration: const BoxDecoration(color: Color(0xFFF59E0B), shape: BoxShape.circle)),
                      const SizedBox(width: 4),
                      Container(width: 8, height: 8, decoration: const BoxDecoration(color: Color(0xFF10B981), shape: BoxShape.circle)),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Text('app.bersihbumi.id', style: TextStyle(color: Colors.white54, fontSize: 8)),
                      ),
                      const Spacer(),
                      const SizedBox(width: 32),
                    ],
                  ),
                ),
                const Divider(height: 1, thickness: 1, color: Colors.white12),
                
                // Tabs
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Text(
                          'CARA PILAH SAMPAH',
                          style: TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.bold),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Text(
                          '3 - 4x Seminggu',
                          style: TextStyle(color: Colors.white70, fontSize: 8, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),

                // Browser content (Folders side-by-side / stacked on mobile)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Column(
                    children: [
                      _buildSortCard(
                        title: 'Sampah Organik',
                        desc: 'Sisa makanan, sayur, buah, daun, dan sisa dapur. (Diolah jadi pupuk kompos gratis)',
                        icon: Icons.eco_outlined,
                        iconColor: const Color(0xFF10B981),
                        bgColor: Colors.white.withOpacity(0.05),
                      ),
                      const SizedBox(height: 8),
                      _buildSortCard(
                        title: 'Sampah Anorganik',
                        desc: 'Plastik, kertas/karton, botol kaca, kardus, kaleng, dan logam. (Diolah lewat alur daur ulang/bank sampah)',
                        icon: Icons.delete_outline,
                        iconColor: const Color(0xFFF59E0B),
                        bgColor: Colors.white.withOpacity(0.05),
                      ),
                    ],
                  ),
                ),
                
                // Bottom quote banner
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.03),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.white.withOpacity(0.05)),
                    ),
                    child: const Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.info_outline, color: Colors.blue, size: 14),
                        SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Mengapa Harus Digital? Ayo, menuju digitalisasi alur kerja di TPST TPA Bersih Bumi, lingkungan bersih bebas dari tumpukan sampah liar!',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 10,
                              height: 1.35,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureItem({
    required String num,
    required String title,
    required String desc,
    required bool isCompleteBadge,
    required String? tag,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.divider),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 24,
            height: 24,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.08),
              shape: BoxShape.circle,
            ),
            child: Text(
              num,
              style: const TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.bold,
                fontSize: 11,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      '$num. $title',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                        color: AppColors.textDark,
                      ),
                    ),
                    if (isCompleteBadge) ...[
                      const SizedBox(width: 6),
                      const Icon(Icons.check_circle, color: Color(0xFF10B981), size: 14),
                    ] else if (tag != null) ...[
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1.5),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          tag,
                          style: const TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                            fontSize: 7.5,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  desc,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.textGray,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSortCard({
    required String title,
    required String desc,
    required IconData icon,
    required Color iconColor,
    required Color bgColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: iconColor, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: iconColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  desc,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 10.5,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWorkflowSection(BuildContext context) {
    final steps = [
      {
        'num': '01',
        'title': 'Daftar & Prepaid GPS',
        'desc': 'Kegiatan mandiri untuk pendaftaran di website publik, lalu tentukan koordinat rumah Anda untuk memudahkan agen rute penjemputan petugas lapangan.'
      },
      {
        'num': '02',
        'title': 'Aktivasi QR Pagar',
        'desc': 'Tim kami menempelkan QR Code Fisik Anti-Cuaca di depan pagar rumah Anda. Check-point darat ini menandakan kesiapan digitalisasi penjemputan warga.'
      },
      {
        'num': '03',
        'title': 'Scan & Anti-Fraud GPS',
        'desc': 'Saat pengangkutan, petugas menimbang volume pilahan Anda. Sistem otomatis mencatat scan QR & timbangan di lokasi untuk mencegah manipulasi data kerja.'
      },
      {
        'num': '04',
        'title': 'Laporan & Resi WhatsApp',
        'desc': 'Timbangan masuk ke server. Anda otomatis dikirimi ringkasan berat sampah serta nominal iuran bulanan langsung ke nomor WhatsApp.'
      },
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.08),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                'ALUR PENDAFTARAN',
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 9,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.0,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Center(
            child: Text(
              'Proses Praktis Bersih Bumi Untuk Kenyamanan Warga',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryDark,
              ),
            ),
          ),
          const SizedBox(height: 16),

          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: steps.length,
            itemBuilder: (context, index) {
              final step = steps[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.divider),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 28,
                        height: 28,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: AppColors.primary.withOpacity(0.08),
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          step['num']!,
                          style: const TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                            fontSize: 11,
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              step['title']!,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                                color: AppColors.textDark,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              step['desc']!,
                              style: const TextStyle(
                                fontSize: 11,
                                color: AppColors.textGray,
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildFAQSection(BuildContext context) {
    final faqs = [
      {
        'q': 'Bagaimana cara mendaftar sebagai pelanggan?',
        'a': 'Pendaftaran sangat mudah, cukup buka aplikasi, klik tombol "Daftar Sekarang", lalu masukkan alamat dan tentukan koordinat penjemputan. Tim Karang Taruna akan datang untuk aktivasi stiker QR dalam 2x24 jam.'
      },
      {
        'q': 'Apakah jadwal pengangkutan bisa disesuaikan?',
        'a': 'Jadwal penjemputan utama disesuaikan per wilayah/dusun demi efisiensi rute armada. Namun, untuk kebutuhan insidental volume besar (misal hajatan/acara), Anda dapat menghubungi CS WhatsApp untuk pengangkutan khusus.'
      },
      {
        'q': 'Apa perbedaan penjemputan depan pagar dengan gang?',
        'a': 'Penjemputan depan pagar dilakukan langsung oleh motor roda tiga atau truk BB. Sedangkan untuk area gang sempit yang tidak bisa dilalui kendaraan, disediakan checkpoint pengumpulan khusus di ujung gang.'
      },
      {
        'q': 'Metode pembayaran apa saja yang tersedia?',
        'a': 'Pembayaran dapat dilakukan secara tunai ke petugas lapangan saat penjemputan, transfer bank, atau melalui e-wallet terpopuler. Anda akan secara otomatis menerima kuitansi pembayaran digital via WhatsApp.'
      },
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.08),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                'FAQ',
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 9,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.0,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Center(
            child: Text(
              'Masih Ada Pertanyaan?',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryDark,
              ),
            ),
          ),
          const SizedBox(height: 12),
          ...faqs.map((faq) => Container(
                margin: const EdgeInsets.only(bottom: 8),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppColors.divider),
                ),
                child: Theme(
                  data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                  child: ExpansionTile(
                    title: Text(
                      faq['q']!,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textDark,
                      ),
                    ),
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 16.0, right: 16.0, bottom: 16.0),
                        child: Text(
                          faq['a']!,
                          style: const TextStyle(
                            fontSize: 11,
                            color: AppColors.textGray,
                            height: 1.45,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              )),
        ],
      ),
    );
  }

  void _showTariffAgreementForm(BuildContext context, String packageName, String priceRange) {
    final formKey = GlobalKey<FormState>();
    final nameController = TextEditingController();
    final phoneController = TextEditingController();
    final addressController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            top: 20,
            left: 20,
            right: 20,
          ),
          child: SafeArea(
            child: SingleChildScrollView(
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Sepakati Tarif: $packageName',
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textDark),
                        ),
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(Icons.close),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Rincian perkiraan tarif: $priceRange per bulan. Pengurus dusun akan melakukan survei lokasi untuk kesepakatan final.',
                      style: const TextStyle(color: AppColors.textGray, fontSize: 12.5),
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: nameController,
                      validator: (val) => val == null || val.trim().isEmpty ? 'Nama lengkap wajib diisi' : null,
                      decoration: InputDecoration(
                        labelText: 'Nama Lengkap Warga',
                        labelStyle: const TextStyle(fontSize: 13),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                        prefixIcon: const Icon(Icons.person_outline, size: 20),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: phoneController,
                      keyboardType: TextInputType.phone,
                      validator: (val) => val == null || val.trim().isEmpty ? 'Nomor WhatsApp wajib diisi' : null,
                      decoration: InputDecoration(
                        labelText: 'Nomor WhatsApp Aktif',
                        labelStyle: const TextStyle(fontSize: 13),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                        prefixIcon: const Icon(Icons.phone_outlined, size: 20),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: addressController,
                      validator: (val) => val == null || val.trim().isEmpty ? 'Alamat lengkap / nomor rumah wajib diisi' : null,
                      decoration: InputDecoration(
                        labelText: 'Alamat Lengkap & Dusun',
                        labelStyle: const TextStyle(fontSize: 13),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                        prefixIcon: const Icon(Icons.map_outlined, size: 20),
                      ),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () {
                        if (formKey.currentState!.validate()) {
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Permintaan kesepakatan tarif paket $packageName berhasil dikirim! Tim kami akan menghubungi Anda via WhatsApp.'),
                              backgroundColor: Colors.green,
                            ),
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        minimumSize: const Size(double.infinity, 48),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      child: const Text('Kirim Pengajuan Tarif', style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
