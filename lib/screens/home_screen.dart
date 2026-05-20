import 'package:flutter/material.dart';
import '../utils/colors.dart';
import 'register_screen.dart';

class HomeScreen extends StatelessWidget {
  final ValueChanged<int>? onTabSelected;
  final bool isLoggedIn;
  final String userName;
  final VoidCallback? onLoginRequested;
  final VoidCallback? onRegisterRequested;

  const HomeScreen({
    super.key,
    this.onTabSelected,
    this.isLoggedIn = false,
    this.userName = '',
    this.onLoginRequested,
    this.onRegisterRequested,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero Section with Gradient Background
            _buildHeroSection(context),

            // Floating Benefit Cards (Horizontal Scroll)
            _buildBenefitSection(),

            const SizedBox(height: 24),

            // Core Philosophy Section
            _buildPhilosophySection(context),

            const SizedBox(height: 28),

            // Services Section
            _buildServicesSection(context),

            const SizedBox(height: 28),

            // News / Journal Section
            _buildNewsSection(context),

            const SizedBox(height: 28),

            // Bottom CTA Banner
            _buildBottomCTABanner(context),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroSection(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isDesktop = size.width > 800;

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.primaryDark,
            Color(0xFF1E3A8A),
            AppColors.primary,
          ],
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
      child: isLoggedIn 
          ? _buildLoggedInHero(context, isDesktop)
          : _buildLoggedOutHero(context, isDesktop),
    );
  }

  Widget _buildLoggedInHero(BuildContext context, bool isDesktop) {
    if (isDesktop) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 6,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeroBadge('ECO-SMART DASHBOARD', Icons.dashboard_outlined),
                const SizedBox(height: 16),
                _buildHeroGreeting(),
                const SizedBox(height: 12),
                const Text(
                  'Selamat datang kembali di portal Bersih Bumi. Semua sistem layanan Anda berjalan dengan normal.',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 13.5,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 24),
                _buildHeroActionButtons(context, isRow: true),
              ],
            ),
          ),
          const SizedBox(width: 32),
          Expanded(
            flex: 5,
            child: _buildMockupDashboardCard(context),
          ),
        ],
      );
    } else {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeroBadge('ECO-SMART DASHBOARD', Icons.dashboard_outlined),
          const SizedBox(height: 16),
          _buildHeroGreeting(),
          const SizedBox(height: 12),
          const Text(
            'Selamat datang kembali di portal Bersih Bumi. Semua sistem layanan Anda berjalan dengan normal.',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 13.5,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 24),
          _buildHeroActionButtons(context, isRow: false),
          const SizedBox(height: 24),
          _buildMockupDashboardCard(context),
        ],
      );
    }
  }

  Widget _buildLoggedOutHero(BuildContext context, bool isDesktop) {
    if (isDesktop) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 6,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeroBadge('PENGELOLAAN SAMPAH MASA DEPAN', Icons.eco),
                const SizedBox(height: 16),
                _buildHeroHeading(),
                const SizedBox(height: 12),
                const Text(
                  'Tim Bersih Bumi menghadirkan solusi cerdas pengelolaan sampah ramah lingkungan untuk mengurangi biaya, meningkatkan kebersihan, dan mendukung kelestarian bumi.',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 13,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 24),
                _buildLoggedOutActionButtons(context, isRow: true),
              ],
            ),
          ),
          const SizedBox(width: 32),
          Expanded(
            flex: 5,
            child: _buildSmartTruckDashboard(),
          ),
        ],
      );
    } else {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeroBadge('PENGELOLAAN SAMPAH MASA DEPAN', Icons.eco),
          const SizedBox(height: 16),
          _buildHeroHeading(),
          const SizedBox(height: 12),
          const Text(
            'Tim Bersih Bumi menghadirkan solusi cerdas pengelolaan sampah ramah lingkungan untuk mengurangi biaya, meningkatkan kebersihan, dan mendukung kelestarian bumi.',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 13,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 24),
          _buildLoggedOutActionButtons(context, isRow: false),
          const SizedBox(height: 24),
          _buildSmartTruckDashboard(),
        ],
      );
    }
  }

  Widget _buildHeroBadge(String text, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.accent.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.accent.withOpacity(0.5), width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: AppColors.accent, size: 14),
          const SizedBox(width: 6),
          Text(
            text,
            style: const TextStyle(
              color: AppColors.accent,
              fontSize: 10,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.0,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroGreeting() {
    return RichText(
      text: TextSpan(
        style: const TextStyle(
          fontSize: 26,
          fontWeight: FontWeight.w800,
          color: Colors.white,
          height: 1.3,
        ),
        children: [
          const TextSpan(text: 'Halo, '),
          TextSpan(
            text: userName,
            style: const TextStyle(
              color: Color(0xFF10B981),
            ),
          ),
          const TextSpan(text: '!'),
        ],
      ),
    );
  }

  Widget _buildHeroHeading() {
    return RichText(
      text: const TextSpan(
        style: TextStyle(
          fontSize: 26,
          fontWeight: FontWeight.w800,
          color: Colors.white,
          height: 1.3,
        ),
        children: [
          TextSpan(text: 'Bergabunglah Bersama Kami Untuk Masa Depan '),
          TextSpan(
            text: 'Manonjaya',
            style: TextStyle(
              color: AppColors.accent,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroActionButtons(BuildContext context, {required bool isRow}) {
    final dashboardBtn = ElevatedButton(
      onPressed: () => onTabSelected?.call(3), // Switch to transparansi (data/dashboard tab)
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF10B981),
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        elevation: 0,
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Buka Dashboard Saya',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5),
          ),
          SizedBox(width: 6),
          Icon(Icons.arrow_forward, size: 16),
        ],
      ),
    );

    final complaintBtn = OutlinedButton(
      onPressed: () => _showComplaintBottomSheet(context),
      style: OutlinedButton.styleFrom(
        foregroundColor: Colors.white,
        side: const BorderSide(color: Colors.white60, width: 1.5),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      child: const Text(
        'Ajukan Komplain',
        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5),
      ),
    );

    if (isRow) {
      return Row(
        children: [
          dashboardBtn,
          const SizedBox(width: 12),
          complaintBtn,
        ],
      );
    } else {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          dashboardBtn,
          const SizedBox(height: 10),
          SizedBox(width: double.infinity, child: complaintBtn),
        ],
      );
    }
  }

  Widget _buildLoggedOutActionButtons(BuildContext context, {required bool isRow}) {
    final registerBtn = ElevatedButton(
      onPressed: () {
        if (onRegisterRequested != null) {
          onRegisterRequested!();
        } else {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const RegisterScreen()),
          );
        }
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.accent,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Daftar Sekarang',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5),
          ),
          SizedBox(width: 6),
          Icon(Icons.arrow_forward, size: 16),
        ],
      ),
    );

    final learnBtn = OutlinedButton(
      onPressed: () => onTabSelected?.call(2), // Switch to edukasi (how it works tab)
      style: OutlinedButton.styleFrom(
        foregroundColor: Colors.white,
        side: const BorderSide(color: Colors.white60, width: 1.5),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.play_circle_outline, size: 16),
          SizedBox(width: 6),
          Text(
            'Cara Kerja',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5),
          ),
        ],
      ),
    );

    if (isRow) {
      return Row(
        children: [
          registerBtn,
          const SizedBox(width: 12),
          learnBtn,
        ],
      );
    } else {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          registerBtn,
          const SizedBox(height: 10),
          SizedBox(width: double.infinity, child: learnBtn),
        ],
      );
    }
  }

  Widget _buildMockupDashboardCard(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Card 1: STATUS LAYANAN & AKUN
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'STATUS LAYANAN & AKUN',
                style: TextStyle(
                  fontSize: 9.5,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textGray,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Iuran Bulanan Anda:',
                        style: TextStyle(
                          fontSize: 11,
                          color: AppColors.textGray,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Rp 0 / bln',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textDark,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFEE2E2), // Soft red background
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: const Color(0xFFFCA5A5)),
                    ),
                    child: const Text(
                      'NONAKTIF',
                      style: TextStyle(
                        color: Color(0xFFDC2626), // Dark red text
                        fontWeight: FontWeight.bold,
                        fontSize: 9.5,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // Subcards Row
        Row(
          children: [
            // Subcard 1
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white.withOpacity(0.15)),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '0 Kali',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Total Pengangkutan',
                      style: TextStyle(
                        fontSize: 9.5,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 12),
            // Subcard 2
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white.withOpacity(0.15)),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Belum Diatur',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Jadwal Berikutnya',
                      style: TextStyle(
                        fontSize: 9.5,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  void _showComplaintBottomSheet(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    final controller = TextEditingController();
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
                        'Ajukan Komplain Layanan',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textDark),
                      ),
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.close),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Punya kendala dengan pengangkutan sampah? Beritahu kami detailnya agar segera kami atasi.',
                    style: TextStyle(color: AppColors.textGray, fontSize: 12.5),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: controller,
                    maxLines: 4,
                    validator: (val) {
                      if (val == null || val.trim().isEmpty) {
                        return 'Silakan masukkan detail komplain Anda';
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      hintText: 'Tuliskan laporan keluhan Anda di sini (misal: sampah belum diangkut sejak kemarin)...',
                      hintStyle: const TextStyle(fontSize: 13, color: AppColors.textGray),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                      filled: true,
                      fillColor: const Color(0xFFF8FAFC),
                    ),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Laporan komplain Anda berhasil terkirim. Tim teknis akan segera memverifikasi.'),
                            backgroundColor: Colors.green,
                          ),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(double.infinity, 48),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    child: const Text('Kirim Laporan Keluhan', style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildSmartTruckDashboard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.4),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.1), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Row(
                children: [
                  Icon(Icons.electric_car, color: AppColors.accent, size: 18),
                  SizedBox(width: 8),
                  Text(
                    'ECO-SMART FLEET',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.accent.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  'GPS ACTIVE',
                  style: TextStyle(
                    color: AppColors.accent,
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            'Truk BB-03: Rute Dusun Patrol',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 11,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _buildPanelStat('5,400 kg', 'Waste Picked', Icons.delete_outline),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildPanelStat('2,840 Bins', 'Active Today', Icons.qr_code_scanner),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPanelStat(String value, String label, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white60, size: 20),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white54,
                  fontSize: 9,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBenefitSection() {
    final List<Map<String, dynamic>> benefits = [
      {'title': 'Jemput Terjadwal', 'desc': '2-3x Seminggu', 'color': Colors.orange, 'isCustomBg': false},
      {'title': 'Tekan Biaya', 'desc': 'Tarif Adil Warga', 'color': Colors.red, 'isCustomBg': false},
      {'title': 'Daur Ulang', 'desc': 'Koin Eco-Points', 'color': AppColors.accent, 'isCustomBg': false},
      {'title': '10+ Tahun', 'desc': 'Mitra Terpercaya', 'color': AppColors.accent, 'isCustomBg': true, 'bgColor': AppColors.accent},
      {'title': 'Hemat 40%', 'desc': 'Potensi Pengeluaran', 'color': AppColors.primary, 'isCustomBg': true, 'bgColor': AppColors.primary},
    ];

    return Container(
      margin: const EdgeInsets.only(top: 20),
      height: 100,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: benefits.length,
        itemBuilder: (context, index) {
          final benefit = benefits[index];
          final bool isCustomBg = benefit['isCustomBg'] as bool;
          final Color textColor = isCustomBg ? Colors.white : AppColors.textDark;
          final Color descColor = isCustomBg ? Colors.white.withOpacity(0.8) : AppColors.textGray;

          return Card(
            elevation: 2,
            margin: const EdgeInsets.only(right: 12, bottom: 8, top: 4),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            clipBehavior: Clip.antiAlias,
            child: Container(
              width: 150,
              color: isCustomBg ? (benefit['bgColor'] as Color) : Colors.white,
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isCustomBg ? Colors.white : (benefit['color'] as Color),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          benefit['title'] as String,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                            color: textColor,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    benefit['desc'] as String,
                    style: TextStyle(
                      fontSize: 10,
                      color: descColor,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildPhilosophySection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'SISTEM PENGELOLAAN TERPADU',
            style: TextStyle(
              color: AppColors.accent,
              fontSize: 11,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.0,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Manonjaya Bersih, Indah & Mutualisme',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryDark,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Kolaborasi aktif pemuda Karang Taruna dan warga untuk mewujudkan tata kelola sampah ramah lingkungan secara mandiri dan digital.',
            style: TextStyle(
              fontSize: 13,
              color: AppColors.textGray,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 16),

          // Video placeholder/badge card
          Container(
            width: double.infinity,
            height: 160,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: LinearGradient(
                colors: [AppColors.primaryDark.withOpacity(0.85), AppColors.primary],
              ),
            ),
            child: const Stack(
              alignment: Alignment.center,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.play_circle_fill,
                      color: Colors.white,
                      size: 48,
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Tonton Profil Bersih Bumi',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildServicesSection(BuildContext context) {
    final List<Map<String, dynamic>> services = [
      {
        'title': 'Pengangkutan Terjadwal',
        'desc': 'Layanan rutin 2-3 kali seminggu tepat di depan pagar rumah Anda.',
        'icon': Icons.local_shipping,
      },
      {
        'title': 'Daur Ulang Digital',
        'desc': 'Timbang, pilah, dan tukarkan sampah anorganik Anda dengan Eco-Points.',
        'icon': Icons.qr_code,
      },
      {
        'title': 'Pengolahan Organik',
        'desc': 'Mengolah sampah sisa makanan menjadi kompos berkualitas tinggi.',
        'icon': Icons.eco,
      },
      {
        'title': 'Aduan Cepat Tanggap',
        'desc': 'Hotline responsif 24 jam untuk laporan dan penjemputan darurat.',
        'icon': Icons.phone_in_talk,
      },
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'LAYANAN KAMI',
                style: TextStyle(
                  color: AppColors.accent,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.0,
                ),
              ),
              TextButton(
                onPressed: () {},
                child: const Row(
                  children: [
                    Text('Lihat Semua', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                    SizedBox(width: 4),
                    Icon(Icons.arrow_forward, size: 12),
                  ],
                ),
              )
            ],
          ),
          const Text(
            'Kami Menyediakan Layanan Eksklusif',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryDark,
            ),
          ),
          const SizedBox(height: 16),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: services.length,
            itemBuilder: (context, index) {
              final service = services[index];
              return Card(
                elevation: 1,
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        backgroundColor: AppColors.secondary,
                        child: Icon(service['icon'], color: AppColors.primary),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              service['title'],
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                                color: AppColors.textDark,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              service['desc'],
                              style: const TextStyle(
                                fontSize: 12,
                                color: AppColors.textGray,
                                height: 1.4,
                              ),
                            ),
                            const SizedBox(height: 8),
                            InkWell(
                              onTap: () {},
                              child: const Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    'Pelajari Lebih',
                                    style: TextStyle(
                                      color: AppColors.primary,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 11,
                                    ),
                                  ),
                                  SizedBox(width: 4),
                                  Icon(Icons.arrow_forward_ios, size: 8, color: AppColors.primary),
                                ],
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

  Widget _buildNewsSection(BuildContext context) {
    final List<Map<String, String>> articles = [
      {
        'category': 'BANK SAMPAH',
        'date': '10 Mei 2026',
        'title': 'Dampak Positif Pilah Sampah Bagi Perekonomian Warga RT 02 Mekarsari',
      },
      {
        'category': 'TEKNOLOGI',
        'date': '06 Mei 2026',
        'title': 'Uji Coba Rute Truk Sampah Pintar Berbasis GPS di Dusun Patrol',
      },
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'KABAR BUMI',
                style: TextStyle(
                  color: AppColors.accent,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.0,
                ),
              ),
              TextButton(
                onPressed: () {},
                child: const Row(
                  children: [
                    Text('Semua Kabar', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                    SizedBox(width: 4),
                    Icon(Icons.arrow_forward, size: 12),
                  ],
                ),
              )
            ],
          ),
          const Text(
            'Jurnal & Kabar Terbaru',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryDark,
            ),
          ),
          const SizedBox(height: 16),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: articles.length,
            itemBuilder: (context, index) {
              final article = articles[index];
              return Card(
                elevation: 1,
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppColors.secondary,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              article['category']!,
                              style: const TextStyle(
                                color: AppColors.primary,
                                fontSize: 9,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          Text(
                            article['date']!,
                            style: const TextStyle(
                              color: AppColors.textGray,
                              fontSize: 10,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        article['title']!,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                          color: AppColors.textDark,
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Row(
                        children: [
                          Text('Baca Artikel', style: TextStyle(fontSize: 11, color: AppColors.primary, fontWeight: FontWeight.bold)),
                          SizedBox(width: 4),
                          Icon(Icons.keyboard_arrow_right, size: 14, color: AppColors.primary),
                        ],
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

  Widget _buildBottomCTABanner(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primaryDark, Color(0xFF1E3A8A)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Text(
            isLoggedIn ? 'Undang Tetangga Anda' : 'Mulai Langkah Hijau Anda',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            isLoggedIn 
                ? 'Bagikan informasi layanan Bersih Bumi ke kerabat Anda untuk bersama-sama menjaga kebersihan lingkungan desa kita.'
                : 'Bergabunglah dengan gerakan bersih bumi hari ini. Pendaftaran gratis dan langsung terintegrasi.',
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 12,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              if (isLoggedIn) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Tautan rujukan berhasil disalin ke clipboard!')),
                );
              } else {
                if (onRegisterRequested != null) {
                  onRegisterRequested!();
                } else {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const RegisterScreen()),
                  );
                }
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.accent,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  isLoggedIn ? 'Bagikan Tautan' : 'Daftar Gratis Sekarang',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(width: 8),
                Icon(isLoggedIn ? Icons.share : Icons.arrow_forward, size: 16),
              ],
            ),
          ),
        ],
      ),
    );
  }
}