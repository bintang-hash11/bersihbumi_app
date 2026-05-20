import 'package:flutter/material.dart';
import '../utils/colors.dart';

class TransparansiScreen extends StatelessWidget {
  final ValueChanged<int>? onTabSelected;
  const TransparansiScreen({super.key, this.onTabSelected});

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

            // Live Stats
            _buildLiveStatsSection(context),

            const SizedBox(height: 28),

            // Leaderboard
            _buildLeaderboardSection(context),

            const SizedBox(height: 28),

            // Operational Map
            _buildOperationalMapSection(context),

            const SizedBox(height: 28),

            // Charts Section
            _buildChartsSection(context),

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
              'DATA TERBUKA',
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
            'Transparansi Data',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Kami percaya keterbukaan data adalah kunci kepercayaan masyarakat. Akses data timbangan IoT secara real-time di sini.',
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

  Widget _buildLiveStatsSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'LIVE STATS',
            style: TextStyle(
              color: AppColors.accent,
              fontSize: 11,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.0,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Real Time Monitoring',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryDark,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Diperbarui otomatis setiap jam oleh timbangan digital IoT.',
            style: TextStyle(
              fontSize: 11.5,
              color: AppColors.textGray,
            ),
          ),
          const SizedBox(height: 16),

          // Auto-stretching rows of stats cards
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: _buildStatCard(
                    title: 'Wilayah Binaan',
                    value: '332 KK',
                    icon: Icons.home_work,
                    details: 'Mekarsari: 162\nPatrol: 98\nLainnya: 72',
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _buildStatCard(
                    title: 'Dampak Ekologi',
                    value: '1,247 kg',
                    icon: Icons.eco,
                    details: 'Organik: 312 kg\nAnorganik: 824 kg\nResidu: 111 kg',
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: _buildStatCard(
                    title: 'Standar Hijau',
                    value: '85%',
                    icon: Icons.recycling,
                    details: 'Plastik: 72%\nKertas: 18%\nLainnya: 10%',
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _buildStatCard(
                    title: 'Respon & Aduan',
                    value: '<12 Menit',
                    icon: Icons.bolt,
                    details: 'Aduan: 14\nDitangani: 2\nSelesai: 12',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required IconData icon,
    required String details,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 16,
              backgroundColor: AppColors.secondary,
              child: Icon(icon, color: AppColors.primary, size: 16),
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: AppColors.textGray,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              value,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w900,
                color: AppColors.primaryDark,
              ),
            ),
            const Divider(height: 12, thickness: 0.5),
            Expanded(
              child: Text(
                details,
                style: const TextStyle(
                  fontSize: 9.5,
                  color: AppColors.textDark,
                  height: 1.3,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLeaderboardSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'PAPAN PERINGKAT',
            style: TextStyle(
              color: AppColors.accent,
              fontSize: 11,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.0,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Pelanggan Terbaik Bulan Ini',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryDark,
            ),
          ),
          const SizedBox(height: 16),

          // Top 3 Podium
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // 2nd Place
              _buildPodiumCol(
                context,
                name: 'Hendra K.',
                xp: '13,440 XP',
                weight: '188 kg',
                rank: '2',
                podiumHeight: 70,
              ),
              const SizedBox(width: 8),
              // 1st Place
              _buildPodiumCol(
                context,
                name: 'Siti R.',
                xp: '14,720 XP',
                weight: '186 kg',
                rank: '1',
                podiumHeight: 95,
                isLeader: true,
              ),
              const SizedBox(width: 8),
              // 3rd Place
              _buildPodiumCol(
                context,
                name: 'Dewi S.',
                xp: '12,200 XP',
                weight: '155 kg',
                rank: '3',
                podiumHeight: 55,
              ),
            ],
          ),

          const SizedBox(height: 20),

          // Top users table / list
          Container(
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.divider),
            ),
            child: ListView(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _buildLeaderboardRow(context, 4, 'AH', 'Ahmad Hidayat', 'Dusun Patrol', '11,400 XP', '132 kg'),
                const Divider(height: 1),
                _buildLeaderboardRow(context, 5, 'SN', 'Siti Nuraeni', 'Dusun Mekarsari', '10,950 XP', '124 kg'),
                const Divider(height: 1),
                _buildLeaderboardRow(context, 6, 'BY', 'Budi Yanto', 'Dusun Legok Oncom', '10,120 XP', '115 kg'),
              ],
            ),
          ),

          const SizedBox(height: 12),

          ElevatedButton(
            onPressed: () => _showCompetisiForm(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.accent,
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 44),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
            ),
            child: const Text('Ikuti Kompetisi Pilah Sampah', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _buildPodiumCol(
    BuildContext context, {
    required String name,
    required String xp,
    required String weight,
    required String rank,
    required double podiumHeight,
    bool isLeader = false,
  }) {
    Color stepColor;
    if (rank == '1') {
      stepColor = const Color(0xFFF59E0B); // Gold
    } else if (rank == '2') {
      stepColor = const Color(0xFF94A3B8); // Silver
    } else {
      stepColor = const Color(0xFFD97706); // Bronze
    }

    return Expanded(
      child: InkWell(
        onTap: () => _showCitizenDetails(
          context,
          name,
          rank == '1' ? 'Dusun Legok Oncom' : rank == '2' ? 'Dusun Patrol' : 'Dusun Harjawinangun',
          xp,
          weight,
          rank,
        ),
        borderRadius: BorderRadius.circular(12),
        child: Column(
          children: [
            CircleAvatar(
              radius: isLeader ? 26 : 22,
              backgroundColor: stepColor,
              child: CircleAvatar(
                radius: isLeader ? 24 : 20,
                backgroundColor: Colors.white,
                child: Text(
                  name.substring(0, 1),
                  style: TextStyle(color: stepColor, fontWeight: FontWeight.bold, fontSize: isLeader ? 14 : 12),
                ),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              name,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11),
              textAlign: TextAlign.center,
            ),
            Text(
              xp,
              style: TextStyle(color: stepColor, fontWeight: FontWeight.bold, fontSize: 9),
            ),
            Text(
              weight,
              style: const TextStyle(color: AppColors.textGray, fontSize: 8.5),
            ),
            const SizedBox(height: 6),
            Container(
              height: podiumHeight,
              width: double.infinity,
              decoration: BoxDecoration(
                color: stepColor,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(8),
                  topRight: Radius.circular(8),
                ),
                boxShadow: [
                  BoxShadow(
                    color: stepColor.withOpacity(0.2),
                    blurRadius: 4,
                    offset: const Offset(0, -2),
                  )
                ]
              ),
              alignment: Alignment.center,
              child: Text(
                rank,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLeaderboardRow(
    BuildContext context,
    int rank,
    String initials,
    String name,
    String hamlet,
    String xp,
    String weight,
  ) {
    return InkWell(
      onTap: () => _showCitizenDetails(context, name, hamlet, xp, weight, '#$rank'),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Row(
          children: [
            Text(
              '#$rank',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textGray),
            ),
            const SizedBox(width: 10),
            CircleAvatar(
              radius: 14,
              backgroundColor: AppColors.secondary,
              child: Text(
                initials,
                style: const TextStyle(fontSize: 10, color: AppColors.primary, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11.5),
                  ),
                  Text(
                    hamlet,
                    style: const TextStyle(fontSize: 9.5, color: AppColors.textGray),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  xp,
                  style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.accent, fontSize: 11),
                ),
                Text(
                  weight,
                  style: const TextStyle(fontSize: 9.5, color: AppColors.textGray),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOperationalMapSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'CAKUPAN LAYANAN',
            style: TextStyle(
              color: AppColors.accent,
              fontSize: 11,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.0,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Peta Wilayah Operasional',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryDark,
            ),
          ),
          const SizedBox(height: 12),

          // Simulated Interactive Map Layout
          Container(
            height: 180,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: AppColors.secondary.withOpacity(0.4),
              border: Border.all(color: AppColors.divider),
            ),
            child: Stack(
              children: [
                Center(
                  child: Icon(Icons.map, size: 64, color: AppColors.primary.withOpacity(0.15)),
                ),
                Positioned(
                  left: 60,
                  top: 40,
                  child: _buildMapPin(context, 'Checkpoint Dusun Patrol', Colors.red),
                ),
                Positioned(
                  right: 40,
                  bottom: 50,
                  child: _buildMapPin(context, 'Checkpoint 2 TBB', AppColors.primary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMapPin(BuildContext context, String label, Color color) {
    return GestureDetector(
      onTap: () => _showCheckpointDetails(context, label),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(6),
              boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
            ),
            child: Text(
              label,
              style: const TextStyle(fontSize: 8.5, fontWeight: FontWeight.bold),
            ),
          ),
          Icon(Icons.location_on, color: color, size: 24),
        ],
      ),
    );
  }

  Widget _buildChartsSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'LAPORAN TRANSPARANSI',
            style: TextStyle(
              color: AppColors.accent,
              fontSize: 11,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.0,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Data Pengelolaan 7 Bulan Terakhir',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryDark,
            ),
          ),
          const SizedBox(height: 16),

          // Line Chart Representation
          Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Perbandingan Sampah Masuk vs Tereduksi (kg)',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11.5, color: AppColors.textDark),
                  ),
                  const SizedBox(height: 16),
                  // Draw Simulated Line Chart
                  CustomPaint(
                    size: const Size(double.infinity, 120),
                    painter: LineChartPainter(),
                  ),
                  const SizedBox(height: 12),
                  // Chart Legends
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildLegend(Colors.blue, 'Sampah Masuk'),
                      const SizedBox(width: 16),
                      _buildLegend(AppColors.accent, 'Sampah Daur Ulang'),
                    ],
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Donut Chart Representation
          Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Komposisi Pengelolaan Sampah',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11.5, color: AppColors.textDark),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      // Donut Circle
                      SizedBox(
                        width: 90,
                        height: 90,
                        child: CustomPaint(
                          painter: DonutChartPainter(),
                        ),
                      ),
                      const SizedBox(width: 20),
                      // Stats Details
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildDonutInfo(AppColors.accent, 'Daur Ulang (848 kg)', '68%'),
                            const SizedBox(height: 6),
                            _buildDonutInfo(Colors.orange, 'Organik / Kompos (334 kg)', '27%'),
                            const SizedBox(height: 6),
                            _buildDonutInfo(Colors.red, 'Residu TPA (75 kg)', '5%'),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLegend(Color color, String label) {
    return Row(
      children: [
        Container(width: 10, height: 10, color: color),
        const SizedBox(width: 6),
        Text(label, style: const TextStyle(fontSize: 10, color: AppColors.textGray)),
      ],
    );
  }

  Widget _buildDonutInfo(Color color, String label, String percentage) {
    return Row(
      children: [
        Container(width: 8, height: 8, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            label,
            style: const TextStyle(fontSize: 10, color: AppColors.textDark),
            overflow: TextOverflow.ellipsis,
          ),
        ),
        Text(
          percentage,
          style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.textDark),
        ),
      ],
    );
  }

  void _showCompetisiForm(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    final nameController = TextEditingController();
    final hamletController = TextEditingController();
    final phoneController = TextEditingController();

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
                        const Text(
                          'Ikuti Kompetisi Pilah Sampah',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textDark),
                        ),
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(Icons.close),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Pilah sampah organik & anorganik Anda untuk mengumpulkan poin (XP). Dapatkan hadiah menarik untuk peringkat teratas setiap bulannya!',
                      style: TextStyle(color: AppColors.textGray, fontSize: 12),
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
                      controller: hamletController,
                      validator: (val) => val == null || val.trim().isEmpty ? 'Dusun wajib diisi' : null,
                      decoration: InputDecoration(
                        labelText: 'Nama Dusun (contoh: Dusun Patrol)',
                        labelStyle: const TextStyle(fontSize: 13),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                        prefixIcon: const Icon(Icons.location_city_outlined, size: 20),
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
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () {
                        if (formKey.currentState!.validate()) {
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Pendaftaran kompetisi untuk ${nameController.text} berhasil dikirim! Silakan kumpulkan poin dari penimbangan sampah Anda.'),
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
                      child: const Text('Daftar Kompetisi Sekarang', style: TextStyle(fontWeight: FontWeight.bold)),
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

  void _showCitizenDetails(BuildContext context, String name, String hamlet, String xp, String weight, String rank) {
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
                    const Text(
                      'Profil Pejuang Lingkungan',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textDark),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: AppColors.secondary,
                      child: Text(
                        name.substring(0, 1),
                        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.primary),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            name,
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textDark),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            hamlet,
                            style: const TextStyle(fontSize: 13, color: AppColors.textGray),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.amber.shade100,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.amber.shade300),
                      ),
                      child: Text(
                        'Peringkat $rank',
                        style: TextStyle(color: Colors.amber.shade800, fontSize: 11, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                const Divider(),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      children: [
                        const Text(
                          'TOTAL XP',
                          style: TextStyle(fontSize: 10, color: AppColors.textGray, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          xp,
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.accent),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        const Text(
                          'TOTAL SAMPAH',
                          style: TextStyle(fontSize: 10, color: AppColors.textGray, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          weight,
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.primary),
                        ),
                      ],
                    ),
                  ],
                ),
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

  void _showCheckpointDetails(BuildContext context, String name) {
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
                      name,
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textDark),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: Colors.green.shade50,
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(color: Colors.green.shade200),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.check_circle, size: 12, color: Colors.green),
                          SizedBox(width: 4),
                          Text(
                            'AKTIF OPERASIONAL',
                            style: TextStyle(color: Colors.green, fontSize: 9, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const Text(
                  'Informasi Titik Checkpoint:',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: AppColors.textDark),
                ),
                const SizedBox(height: 6),
                const Text(
                  '• Jenis Timbangan: IoT Weight Scale v2.1\n'
                  '• Kapasitas Maks: 500 kg per hari\n'
                  '• Waktu Operasional: Rabu & Minggu (06:00 - 09:00 WIB)\n'
                  '• Petugas Penanggung Jawab: Karang Taruna Posko I',
                  style: TextStyle(fontSize: 12.5, color: AppColors.textGray, height: 1.5),
                ),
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

// Custom Painter to draw a clean simulated line chart
class LineChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paintBlue = Paint()
      ..color = Colors.blue
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke;

    final paintGreen = Paint()
      ..color = AppColors.accent
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke;

    final axisPaint = Paint()
      ..color = Colors.grey.shade300
      ..strokeWidth = 1.0;

    // Draw grid axes
    canvas.drawLine(Offset(0, size.height), Offset(size.width, size.height), axisPaint);
    canvas.drawLine(const Offset(0, 0), Offset(0, size.height), axisPaint);

    // Blue points: Oct, Nov, Dec, Jan, Feb, Mar, Apr
    final bluePoints = [
      Offset(0, size.height * 0.8),
      Offset(size.width * 0.16, size.height * 0.7),
      Offset(size.width * 0.33, size.height * 0.75),
      Offset(size.width * 0.5, size.height * 0.5),
      Offset(size.width * 0.66, size.height * 0.4),
      Offset(size.width * 0.83, size.height * 0.3),
      Offset(size.width, size.height * 0.15),
    ];

    // Green points (always slightly below blue points)
    final greenPoints = [
      Offset(0, size.height * 0.9),
      Offset(size.width * 0.16, size.height * 0.82),
      Offset(size.width * 0.33, size.height * 0.85),
      Offset(size.width * 0.5, size.height * 0.62),
      Offset(size.width * 0.66, size.height * 0.5),
      Offset(size.width * 0.83, size.height * 0.38),
      Offset(size.width, size.height * 0.22),
    ];

    // Connect points
    for (int i = 0; i < bluePoints.length - 1; i++) {
      canvas.drawLine(bluePoints[i], bluePoints[i + 1], paintBlue);
      canvas.drawLine(greenPoints[i], greenPoints[i + 1], paintGreen);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// Custom Painter to draw a clean simulated donut chart
class DonutChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const double strokeWidth = 16.0;
    final Rect rect = Rect.fromCircle(
      center: Offset(size.width / 2, size.height / 2),
      radius: (size.width - strokeWidth) / 2,
    );

    // Daur Ulang 68% (accent green) -> start 0 (top-most / -pi/2), angle = 68% of 2*pi
    final paintGreen = Paint()
      ..color = AppColors.accent
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    // Organik 27% (orange)
    final paintOrange = Paint()
      ..color = Colors.orange
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    // Residu 5% (red)
    final paintRed = Paint()
      ..color = Colors.red
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    const double startAngle = -1.570796; // -90 degrees in radians (top of circle)
    const double greenAngle = 6.283185 * 0.68;
    const double orangeAngle = 6.283185 * 0.27;
    const double redAngle = 6.283185 * 0.05;

    canvas.drawArc(rect, startAngle, greenAngle - 0.05, false, paintGreen);
    canvas.drawArc(rect, startAngle + greenAngle, orangeAngle - 0.05, false, paintOrange);
    canvas.drawArc(rect, startAngle + greenAngle + orangeAngle, redAngle - 0.05, false, paintRed);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
