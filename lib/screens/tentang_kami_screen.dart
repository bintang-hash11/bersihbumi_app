import 'package:flutter/material.dart';
import '../utils/colors.dart';

class TentangKamiScreen extends StatelessWidget {
  final ValueChanged<int>? onTabSelected;
  const TentangKamiScreen({super.key, this.onTabSelected});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero Section
            _buildHeroSection(context),

            const SizedBox(height: 24),

            // Introduction & Origin Story
            _buildStorySection(context),

            const SizedBox(height: 28),

            // Vertical Timeline
            _buildTimelineSection(context),

            const SizedBox(height: 28),

            // Values Section
            _buildValuesSection(context),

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
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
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
                    'GERAKAN PEMUDA',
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
                  'Tentang Kami',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Lebih dari sekadar pengelola sampah. Kami adalah gerakan pemuda Karang Taruna Jaya Mandiri Desa Manonjaya yang lahir dari kepedulian nyata.',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          // Large styled logo container
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.accent, width: 2),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.15),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            padding: const EdgeInsets.all(4),
            child: ClipOval(
              child: Image.asset(
                'assets/images/logo.png',
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStorySection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(color: AppColors.secondary, borderRadius: BorderRadius.circular(6)),
            child: const Text(
              'AWAL MULA',
              style: TextStyle(color: AppColors.primary, fontSize: 8.5, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 8),
          RichText(
            text: const TextSpan(
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryDark,
                height: 1.3,
              ),
              children: [
                TextSpan(text: 'Dibangun dari semangat pemuda '),
                TextSpan(text: 'untuk bumi', style: TextStyle(color: AppColors.accent)),
                TextSpan(text: '.'),
              ],
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Gerakan ini dimulai tahun 2022 dari inisiatif 6 pemuda relawan yang mengangkut sampah dari 30 rumah tangga secara mandiri. Kini, gerakan kami berkembang melayani ratusan keluarga di 4 dusun di Desa Manonjaya dengan sistem timbangan digital.',
            style: TextStyle(fontSize: 12.5, color: AppColors.textGray, height: 1.45),
          ),
          const SizedBox(height: 16),

          // Two badges side-by-side
          Row(
            children: [
              Expanded(
                child: _buildStoryBadge(
                  Icons.restore_from_trash,
                  'Sampah Terpilah',
                  'Memisahkan sampah sejak dari dapur warga.',
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _buildStoryBadge(
                  Icons.eco,
                  '100% Untuk Bumi',
                  'Minimalisir residu, olah menjadi kompos.',
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Checkmarks List
          _buildStoryCheck('Dikelola penuh oleh Pemuda Karang Taruna Desa Manonjaya.'),
          _buildStoryCheck('Transparansi data timbangan digital secara real-time.'),
          _buildStoryCheck('Insentif koin reward (Eco-Points) untuk warga terdaftar.'),

          const SizedBox(height: 16),

          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.accent,
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 44),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
            ),
            child: const Text('Pelajari Layanan Kami', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _buildStoryBadge(IconData icon, String title, String desc) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.accent, size: 20),
          const SizedBox(height: 6),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: AppColors.textDark)),
          const SizedBox(height: 4),
          Text(desc, style: const TextStyle(fontSize: 9.5, color: AppColors.textGray, height: 1.3)),
        ],
      ),
    );
  }

  Widget _buildStoryCheck(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.check_circle, color: AppColors.accent, size: 16),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 11.5, color: AppColors.textDark),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimelineSection(BuildContext context) {
    final milestones = [
      {
        'year': '2022',
        'title': 'AWAL MULA GERAKAN',
        'desc': 'Gerakan Mandiri dengan Gerobak Kayu. Mengangkut sampah 30 rumah perdana.'
      },
      {
        'year': '2023',
        'title': 'EKSPANSI & DIGITALISASI',
        'desc': 'Pelayanan meluas ke empat dusun di Manonjaya. Sistem data warga mulai dicatat.'
      },
      {
        'year': '2024',
        'title': 'PROGRAM ECO-POINTS',
        'desc': 'Peluncuran insentif koin reward pilah sampah dapur untuk memicu partisipasi warga.'
      },
      {
        'year': '2025',
        'title': 'PLATFORM DIGITAL',
        'desc': 'Peluncuran sistem dashboard real-time berbasis stiker QR untuk keamanan timbangan.'
      },
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(color: AppColors.secondary, borderRadius: BorderRadius.circular(6)),
            child: const Text(
              'PERJALANAN KAMI',
              style: TextStyle(color: AppColors.primary, fontSize: 8.5, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Dari Nol Menuju Dampak Nyata',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryDark,
            ),
          ),
          const SizedBox(height: 16),

          // Timeline Tree Widget
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: milestones.length,
            itemBuilder: (context, index) {
              final ms = milestones[index];
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Timeline line & circle
                  Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          ms['year']!,
                          style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                        ),
                      ),
                      Container(
                        width: 2,
                        height: 60,
                        color: index == milestones.length - 1 ? Colors.transparent : AppColors.divider,
                      ),
                    ],
                  ),
                  const SizedBox(width: 14),
                  // Timeline details card
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 2.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            ms['title']!,
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.primaryDark),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            ms['desc']!,
                            style: const TextStyle(fontSize: 11, color: AppColors.textGray, height: 1.3),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildValuesSection(BuildContext context) {
    final values = [
      {
        'title': 'Transparansi',
        'desc': 'Setiap gram timbangan dicatat di dashboard real-time warga.',
        'icon': Icons.visibility
      },
      {
        'title': 'Ketepatan Waktu',
        'desc': 'SLA 96.7% ketepatan waktu angkut armada roda tiga.',
        'icon': Icons.alarm
      },
      {
        'title': 'Kualitas Terjamin',
        'desc': 'Mengikuti standar pengelolaan pupuk organik bersertifikasi.',
        'icon': Icons.workspace_premium
      },
      {
        'title': 'Berbasis Komunitas',
        'desc': 'Membuka lapangan kerja dan mendukung dana sosial Karang Taruna.',
        'icon': Icons.people_outline
      },
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(color: AppColors.secondary, borderRadius: BorderRadius.circular(6)),
            child: const Text(
              'NILAI KAMI',
              style: TextStyle(color: AppColors.primary, fontSize: 8.5, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Prinsip Yang Memandu Kami',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryDark,
            ),
          ),
          const SizedBox(height: 16),

          // Misi Kami Card (Accent background)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.accent,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Misi Kami',
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 15),
                ),
                SizedBox(height: 8),
                Text(
                  'Mewujudkan sistem pengelolaan sampah yang inklusif, efisien, dan berkelanjutan demi kualitas hidup masyarakat Manonjaya yang lebih baik.',
                  style: TextStyle(color: Colors.white, fontSize: 11.5, height: 1.45),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Grid of 4 values
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 0.95,
            ),
            itemCount: values.length,
            itemBuilder: (context, index) {
              final val = values[index];
              return Card(
                elevation: 1,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 14,
                        backgroundColor: AppColors.secondary,
                        child: Icon(val['icon'] as IconData, color: AppColors.primary, size: 14),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        val['title'] as String,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11.5, color: AppColors.textDark),
                      ),
                      const SizedBox(height: 4),
                      Expanded(
                        child: Text(
                          val['desc'] as String,
                          style: const TextStyle(fontSize: 9.5, color: AppColors.textGray, height: 1.3),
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
}
