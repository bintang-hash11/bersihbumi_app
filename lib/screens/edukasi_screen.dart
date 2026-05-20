import 'package:flutter/material.dart';
import '../utils/colors.dart';

class EdukasiScreen extends StatefulWidget {
  final ValueChanged<int>? onTabSelected;
  const EdukasiScreen({super.key, this.onTabSelected});

  @override
  State<EdukasiScreen> createState() => _EdukasiScreenState();
}

class _EdukasiScreenState extends State<EdukasiScreen> {
  int _selectedHamletIndex = 2; // Default to Dusun Legok Oncom (active in design)
  final List<String> _hamlets = [
    'Dusun Patrol',
    'Dusun Mekarsari',
    'Dusun Legok Oncom',
    'Dusun Harjawinangun',
    'Luar Desa'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero
            _buildHeroSection(context),

            const SizedBox(height: 24),

            // Schedules and Calendar
            _buildSchedulesSection(context),

            const SizedBox(height: 28),

            // Educational Center
            _buildEducationalSection(context),

            const SizedBox(height: 28),

            // News & Announcements
            _buildNewsSection(context),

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
              'EDUKASI & INFORMASI',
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
            'Informasi & Edukasi',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Lacak jadwal pengangkutan dusun Anda, posisi armada GPS, serta baca artikel edukasi pilah sampah dapur.',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 13,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSchedulesSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            'KALENDER OPERASIONAL',
            style: TextStyle(
              color: AppColors.accent,
              fontSize: 11,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.0,
            ),
          ),
        ),
        const SizedBox(height: 4),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            'Jadwal Pengangkutan per Dusun',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryDark,
            ),
          ),
        ),
        const SizedBox(height: 12),

        // Hamlet Selector (Horizontal scroll list)
        SizedBox(
          height: 38,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: _hamlets.length,
            itemBuilder: (context, index) {
              final isSelected = index == _selectedHamletIndex;
              return Container(
                margin: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(
                    _hamlets[index],
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: isSelected ? Colors.white : AppColors.primary,
                    ),
                  ),
                  selected: isSelected,
                  selectedColor: AppColors.primary,
                  backgroundColor: AppColors.secondary.withOpacity(0.5),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                  onSelected: (val) {
                    setState(() {
                      _selectedHamletIndex = index;
                    });
                  },
                ),
              );
            },
          ),
        ),

        const SizedBox(height: 16),

        // Selected Hamlet Details Card
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Card(
            elevation: 2,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _hamlets[_selectedHamletIndex],
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppColors.primaryDark),
                      ),
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                            decoration: BoxDecoration(
                              color: AppColors.primary.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: const Text(
                              'WILAYAH OPERASIONAL',
                              style: TextStyle(color: AppColors.primary, fontSize: 7.5, fontWeight: FontWeight.bold),
                            ),
                          ),
                          const SizedBox(width: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                            decoration: BoxDecoration(
                              color: AppColors.accent.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: const Text(
                              "TERLAYANI SEJAK '23",
                              style: TextStyle(color: AppColors.accent, fontSize: 7.5, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Divider(height: 1, thickness: 0.5),
                  const SizedBox(height: 12),
                  const Text('Alur Penjemputan Warga:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textDark)),
                  const SizedBox(height: 10),
                  _buildTimelineItem(
                    'Pukul 06:00 WIB',
                    'Pemilahan & Persiapan',
                    'Warga meletakkan wadah sampah (Organik & Anorganik) di depan rumah/pagar sebelum armada melintas.',
                  ),
                  _buildTimelineItem(
                    'Pukul 06:30 - 08:00 WIB',
                    'Proses Angkut & Poin',
                    'Truk melintas untuk mengangkut sampah, menimbang muatan, dan scan kode QR pagar warga untuk reward Eco-Points.',
                  ),
                  const Divider(height: 20, thickness: 0.5),
                  
                  // Two side-by-side smaller sub-cards
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: AppColors.background,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: AppColors.divider),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    'Armada Designated',
                                    style: TextStyle(fontSize: 9, color: AppColors.textGray, fontWeight: FontWeight.bold),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: AppColors.accent.withOpacity(0.15),
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: const Text(
                                      'LENGKAP',
                                      style: TextStyle(color: AppColors.accent, fontSize: 6.5, fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              const Text(
                                'Truk BB-03',
                                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textDark),
                              ),
                              const Text(
                                'Kapasitas: 3 Ton (2 Truk)',
                                style: TextStyle(fontSize: 9, color: AppColors.textGray),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: AppColors.background,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: AppColors.divider),
                          ),
                          child: const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Cakupan Layanan',
                                    style: TextStyle(fontSize: 9, color: AppColors.textGray, fontWeight: FontWeight.bold),
                                  ),
                                  Icon(Icons.people_outline, size: 12, color: AppColors.textGray),
                                ],
                              ),
                              SizedBox(height: 6),
                              Text(
                                '94 KK',
                                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textDark),
                              ),
                              Text(
                                'Area: RT 01-03, RW 10-12',
                                style: TextStyle(fontSize: 9, color: AppColors.textGray),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),

        const SizedBox(height: 16),

        // Simulated Calendar view
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Card(
            elevation: 1,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Kalender Mei 2026', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                  const SizedBox(height: 12),
                  
                  // Compact calendar grid with weekdays header aligned
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 7,
                      mainAxisSpacing: 8,
                      crossAxisSpacing: 4,
                      childAspectRatio: 1.2,
                    ),
                    itemCount: 42,
                    itemBuilder: (context, index) {
                      if (index < 7) {
                        final weekdays = ['S', 'S', 'R', 'K', 'J', 'S', 'M'];
                        return Center(
                          child: Text(
                            weekdays[index],
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textGray,
                            ),
                          ),
                        );
                      }
                      
                      // May 1, 2026 starts on Friday (index 11 in grid, which is 7 + 4 empty days)
                      final day = index - 10;
                      if (day <= 0 || day > 31) {
                        return const SizedBox.shrink();
                      }

                      // Wednesdays (6, 13, 20, 27) and Sundays (3, 10, 17, 24, 31) are pickup days
                      final isPickupDay = (day % 7 == 6) || (day % 7 == 3);
                      return InkWell(
                        onTap: () => _showCalendarDayDetails(context, day, isPickupDay),
                        borderRadius: BorderRadius.circular(13),
                        child: Center(
                          child: Container(
                            width: 26,
                            height: 26,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: isPickupDay ? AppColors.accent.withOpacity(0.15) : Colors.transparent,
                              border: isPickupDay ? Border.all(color: AppColors.accent, width: 1) : null,
                              shape: BoxShape.circle,
                            ),
                            child: Text(
                              '$day',
                              style: TextStyle(
                                fontSize: 10.5,
                                fontWeight: isPickupDay ? FontWeight.bold : FontWeight.normal,
                                color: isPickupDay ? AppColors.accent : AppColors.textDark,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 14),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Progres Bulan Ini: 4/9 Penjemputan', style: TextStyle(fontSize: 11, color: AppColors.textGray)),
                      Icon(Icons.check_circle, color: AppColors.accent, size: 16),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const LinearProgressIndicator(
                    value: 4 / 9,
                    backgroundColor: AppColors.divider,
                    color: AppColors.accent,
                    borderRadius: BorderRadius.all(Radius.circular(4)),
                  ),
                  const SizedBox(height: 14),
                  
                  // Yellow warning notice from design
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFEF3C7),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFFCD34D)),
                    ),
                    child: const Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.warning_amber_rounded, color: Color(0xFFD97706), size: 18),
                        SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'PENTING: Harap mengeluarkan dan meletakkan sampah terpilah di depan pagar sebelum jam 06:00 WIB pagi pada jadwal penjemputan.',
                            style: TextStyle(
                              color: Color(0xFF92400E),
                              fontSize: 10.5,
                              height: 1.35,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTimelineItem(String time, String title, String desc) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11.5)),
                    Text(time, style: const TextStyle(color: AppColors.primary, fontSize: 10, fontWeight: FontWeight.bold)),
                  ],
                ),
                Text(desc, style: const TextStyle(color: AppColors.textGray, fontSize: 10.5, height: 1.3)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEducationalSection(BuildContext context) {
    final categories = ['Semua', 'Recycle', 'Kompos', 'Regulasi', 'Tips'];
    final articles = [
      {
        'tag': 'REGULASI',
        'title': 'Regulasi Pengelolaan Sampah B3 Skala Rumah Tangga',
        'desc': 'Kenali jenis sampah berbahaya dari kosmetik dan elektronik bekas di rumah.',
      },
      {
        'tag': 'DAUR ULANG',
        'title': 'Panduan Sukses Daur Ulang Plastik Rumah Tangga',
        'desc': 'Langkah praktis membersihkan dan memilah plastik agar laku di Bank Sampah.',
      },
      {
        'tag': 'KOMPOS',
        'title': 'Mengenal Sistem Bank Sampah & Cara Kerjanya',
        'desc': 'Bagaimana sampah organik diolah menjadi pupuk kompos yang menghasilkan poin.',
      },
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'PUSAT EDUKASI',
            style: TextStyle(
              color: AppColors.accent,
              fontSize: 11,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.0,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Mulai Belajar & Kumpul Koin Warga',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryDark,
            ),
          ),
          const SizedBox(height: 12),

          // Categories List
          SizedBox(
            height: 30,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final isFirst = index == 0;
                return Container(
                  margin: const EdgeInsets.only(right: 8),
                  child: TextButton(
                    onPressed: () {},
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      backgroundColor: isFirst ? AppColors.secondary : Colors.transparent,
                      foregroundColor: isFirst ? AppColors.primary : AppColors.textGray,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    ),
                    child: Text(categories[index], style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold)),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 16),

          // Articles
          ...articles.map((art) => Card(
                elevation: 1,
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                        decoration: BoxDecoration(color: AppColors.secondary, borderRadius: BorderRadius.circular(4)),
                        child: Text(
                          art['tag']!,
                          style: const TextStyle(color: AppColors.primary, fontSize: 8.5, fontWeight: FontWeight.bold),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        art['title']!,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: AppColors.textDark),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        art['desc']!,
                        style: const TextStyle(color: AppColors.textGray, fontSize: 11, height: 1.3),
                      ),
                    ],
                  ),
                ),
              )),
        ],
      ),
    );
  }

  Widget _buildNewsSection(BuildContext context) {
    final recentNews = [
      {'tag': 'KEMITRAAN', 'time': '2 hari lalu', 'title': 'Kolaborasi Dinas Lingkungan Hidup Terkait Standar Kompos'},
      {'tag': 'PENGUMUMAN', 'time': '5 hari lalu', 'title': 'Evaluasi Tarif Iuran Dusun Mekarsari Semester I'},
      {'tag': 'TIPS & TRIK', 'time': '1 minggu lalu', 'title': 'Praktis Membuat Kompos di Dalam Rumah Sempit'},
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'BERITA & PENGUMUMAN',
            style: TextStyle(
              color: AppColors.accent,
              fontSize: 11,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.0,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Update Terkini Bersih Bumi',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryDark,
            ),
          ),
          const SizedBox(height: 16),

          // Main story card
          Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            color: AppColors.primaryDark,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(4)),
                        child: const Text('PENTING', style: TextStyle(color: Colors.white, fontSize: 8.5, fontWeight: FontWeight.bold)),
                      ),
                      const Text('14 Mei 2026', style: TextStyle(color: Colors.white54, fontSize: 10)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Penyesuaian Jadwal Penarikan Operasional Sampah Selama Libur Lebaran 2026',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13.5, height: 1.4),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Selama masa libur Idul Fitri, jadwal penarikan dimajukan 1 hari lebih awal. Harap meletakkan sampah terpilah di depan gerbang sebelum 06.00 WIB.',
                    style: TextStyle(color: Colors.white70, fontSize: 11, height: 1.3),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Secondary news items
          ...recentNews.map((news) => Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 50,
                      alignment: Alignment.center,
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.secondary,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        news['tag']!.split(' ')[0],
                        style: const TextStyle(color: AppColors.primary, fontSize: 8, fontWeight: FontWeight.bold),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            news['title']!,
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textDark),
                          ),
                          Text(news['time']!, style: const TextStyle(color: AppColors.textGray, fontSize: 10)),
                        ],
                      ),
                    ),
                  ],
                ),
              )),
        ],
      ),
    );
  }

  void _showCalendarDayDetails(BuildContext context, int day, bool isPickupDay) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Detail Tanggal $day Mei 2026',
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textDark),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                if (isPickupDay) ...[
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: AppColors.accent.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: AppColors.accent.withOpacity(0.4)),
                        ),
                        child: const Row(
                          children: [
                            Icon(Icons.calendar_today, size: 12, color: AppColors.accent),
                            SizedBox(width: 4),
                            Text(
                              'HARI PENJEMPUTAN',
                              style: TextStyle(color: AppColors.accent, fontSize: 9, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: Colors.blue.shade50,
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: Colors.blue.shade200),
                        ),
                        child: Text(
                          day % 7 == 6 ? 'RABU' : 'MINGGU',
                          style: TextStyle(color: Colors.blue.shade700, fontSize: 9, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Jadwal Pengangkutan:',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: AppColors.textDark),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    '• Jam 06:00 - 08:00 WIB: Truk BB-03 akan menyusuri area RT 01-03.\n'
                    '• Jenis Sampah: Sampah Organik (Ember Hijau) dan Sampah Anorganik (Tas Biru).\n'
                    '• Petugas Lapangan: Pak Slamet & Tim.',
                    style: TextStyle(fontSize: 12.5, color: AppColors.textGray, height: 1.5),
                  ),
                ] else ...[
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: const Row(
                          children: [
                            Icon(Icons.event_busy, size: 12, color: AppColors.textGray),
                            SizedBox(width: 4),
                            Text(
                              'TIDAK ADA JADWAL',
                              style: TextStyle(color: AppColors.textGray, fontSize: 9, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Tidak ada penjemputan sampah rutin pada hari ini. Penjemputan rutin berikutnya dijadwalkan pada hari Rabu / Minggu terdekat.',
                    style: TextStyle(fontSize: 12.5, color: AppColors.textGray, height: 1.5),
                  ),
                ],
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    minimumSize: const Size(double.infinity, 46),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  child: const Text('Tutup', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
