import 'package:flutter/material.dart';
import '../utils/colors.dart';

class KolektorDashboardScreen extends StatefulWidget {
  const KolektorDashboardScreen({super.key});

  @override
  State<KolektorDashboardScreen> createState() => _KolektorDashboardScreenState();
}

class _KolektorDashboardScreenState extends State<KolektorDashboardScreen> {
  int _selectedMenuIndex = 0;

  final List<Map<String, dynamic>> _tagihanList = [
    {
      'nama': 'Bpk. Suryadi',
      'alamat': 'Sukasari RT 02',
      'periode': 'Mar-Apr \'26',
      'tunggakan': 'Rp 40.000',
      'status': '2 BLN',
      'statusColor': Colors.red,
      'isLunas': false,
    },
    {
      'nama': 'Bpk. Budi',
      'alamat': 'Sukasari RT 01',
      'periode': 'Apr \'26',
      'tunggakan': 'Rp 20.000',
      'status': '1 BLN',
      'statusColor': Colors.orange,
      'isLunas': false,
    },
    {
      'nama': 'Bpk. Sugandi',
      'alamat': 'Sukasari RT 03',
      'periode': 'Mei \'26',
      'tunggakan': 'Rp 0',
      'status': 'LUNAS',
      'statusColor': const Color(0xFF10B981),
      'isLunas': true,
    },
    {
      'nama': 'Bpk. Mulyadi',
      'alamat': 'Sukasari RT 02',
      'periode': 'Mei \'26',
      'tunggakan': 'Rp 0',
      'status': 'LUNAS',
      'statusColor': const Color(0xFF10B981),
      'isLunas': true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 800;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: isDesktop
          ? null
          : AppBar(
              backgroundColor: AppColors.primaryDark,
              foregroundColor: Colors.white,
              title: const Text(
                'Tagihan & Penagihan',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              actions: [
                IconButton(
                  icon: const Icon(Icons.logout),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
      drawer: isDesktop ? null : _buildDrawer(),
      body: Row(
        children: [
          if (isDesktop) _buildSidebar(),
          Expanded(
            child: Column(
              children: [
                if (isDesktop) _buildTopBar(),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildHeader(),
                        const SizedBox(height: 24),
                        _buildStatCards(isDesktop),
                        const SizedBox(height: 28),
                        _buildDaftarTagihanHeader(),
                        const SizedBox(height: 16),
                        _buildSearchBar(),
                        const SizedBox(height: 16),
                        _buildTagihanList(),
                        const SizedBox(height: 40),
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

  Widget _buildDrawer() {
    return Drawer(
      backgroundColor: AppColors.primaryDark,
      child: _buildSidebarContent(),
    );
  }

  Widget _buildSidebar() {
    return Container(
      width: 280,
      color: AppColors.primaryDark,
      child: _buildSidebarContent(),
    );
  }

  Widget _buildSidebarContent() {
    return Column(
      children: [
        const SizedBox(height: 40),
        // User Profile
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: AppColors.accent,
                child: const Text('J', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Joko (KOL-01)', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                    Text('KOLEKTOR LAPANGAN', style: TextStyle(color: AppColors.accent, fontSize: 11, fontWeight: FontWeight.bold)),
                    SizedBox(height: 2),
                    Text('Area: Dusun Sukasari', style: TextStyle(color: Colors.white70, fontSize: 11)),
                  ],
                ),
              )
            ],
          ),
        ),
        const SizedBox(height: 30),
        const Divider(color: Colors.white24, height: 1),
        const SizedBox(height: 20),
        
        // Menu Header
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text('MENU PETUGAS', style: TextStyle(color: Colors.white54, fontSize: 11, fontWeight: FontWeight.bold)),
          ),
        ),
        const SizedBox(height: 10),
        
        // Menus
        _buildMenuTile(0, Icons.list_alt, 'Daftar Tagihan'),
        _buildMenuTile(1, Icons.bar_chart, 'Rekap Setoran'),
        _buildMenuTile(2, Icons.person_outline, 'Profil Saya'),
        
        const Spacer(),
        
        // Logout
        const Divider(color: Colors.white24, height: 1),
        ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
          leading: const Icon(Icons.exit_to_app, color: Colors.redAccent),
          title: const Text('Keluar / Logout', style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
          onTap: () {
            Navigator.pop(context);
          },
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildMenuTile(int index, IconData icon, String title) {
    final isSelected = _selectedMenuIndex == index;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: isSelected ? Colors.white.withOpacity(0.1) : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
        border: isSelected ? Border.all(color: Colors.white.withOpacity(0.2)) : null,
      ),
      child: ListTile(
        leading: Icon(icon, color: isSelected ? Colors.white : Colors.white70, size: 22),
        title: Text(
          title, 
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.white70,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            fontSize: 14,
          )
        ),
        onTap: () {
          setState(() {
            _selectedMenuIndex = index;
          });
          if (MediaQuery.of(context).size.width <= 800) {
            Navigator.pop(context); // Close drawer on mobile
          }
        },
      ),
    );
  }

  Widget _buildTopBar() {
    return Container(
      height: 70,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: AppColors.divider, width: 1)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Image.asset('assets/images/logo.png', height: 28, width: 28, errorBuilder: (context, error, stackTrace) => const Icon(Icons.eco, color: AppColors.primary)),
              const SizedBox(width: 12),
              const Text(
                'Buku Tagihan & Penagihan Iuran',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.primaryDark),
              ),
            ],
          ),
          Row(
            children: [
              const Text('Joko (KOL-01)', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.textDark)),
              const SizedBox(width: 16),
              IconButton(
                icon: const Icon(Icons.exit_to_app, color: Colors.red),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.primary.withOpacity(0.3)),
      ),
      child: const Row(
        children: [
          Icon(Icons.assignment, color: AppColors.primary),
          SizedBox(width: 12),
          Text(
            'TARGET PENAGIHAN BULANAN — DUSUN SUKASARI',
            style: TextStyle(
              color: AppColors.primaryDark,
              fontWeight: FontWeight.bold,
              fontSize: 13,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCards(bool isDesktop) {
    Widget card1 = _buildStatCard(
      title: '🎯 TARGET PENAGIHAN BULANAN',
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildStatRow('Nominal Target:', 'Rp 3.000.000'),
          const SizedBox(height: 8),
          _buildStatRow('Sisa Tagihan:', 'Rp 1.200.000', isBold: true, color: Colors.orange),
          const SizedBox(height: 8),
          _buildStatRow('Cakupan:', '150 Kepala Keluarga'),
        ],
      ),
    );

    Widget card2 = _buildStatCard(
      title: '💵 TOTAL SETORAN TUNAI SEKARANG',
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Uang Tunai di Tangan:', style: TextStyle(color: AppColors.textGray, fontSize: 13)),
          const SizedBox(height: 6),
          Row(
            children: [
              const Text(
                'Rp 1.800.000',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.textDark),
              ),
              const SizedBox(width: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFF10B981).withOpacity(0.15),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Text('🟢 TERKUMPUL', style: TextStyle(color: Color(0xFF10B981), fontSize: 10, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.blue.withOpacity(0.1),
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: Colors.blue.withOpacity(0.3)),
            ),
            child: const Row(
              children: [
                Icon(Icons.info_outline, size: 16, color: Colors.blue),
                SizedBox(width: 8),
                Text('Setor ke Bendahara Hari Ini!', style: TextStyle(fontSize: 12, color: Colors.blue, fontWeight: FontWeight.bold)),
              ],
            ),
          )
        ],
      ),
    );

    if (isDesktop) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: card1),
          const SizedBox(width: 20),
          Expanded(child: card2),
        ],
      );
    } else {
      return Column(
        children: [
          card1,
          const SizedBox(height: 16),
          card2,
        ],
      );
    }
  }

  Widget _buildStatCard({required String title, required Widget content}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4)),
        ],
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: AppColors.textGray)),
          const SizedBox(height: 16),
          const Divider(height: 1),
          const SizedBox(height: 16),
          content,
        ],
      ),
    );
  }

  Widget _buildStatRow(String label, String value, {bool isBold = false, Color color = AppColors.textDark}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: AppColors.textGray, fontSize: 13)),
        Text(
          value,
          style: TextStyle(
            color: color,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            fontSize: 14,
          ),
        ),
      ],
    );
  }

  Widget _buildDaftarTagihanHeader() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '📖 BUKU DAFTAR TAGIHAN WARGA',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.primaryDark),
        ),
        SizedBox(height: 4),
        Text(
          '(Urut Prioritas Tunggakan Terlama)',
          style: TextStyle(color: AppColors.textGray, fontSize: 13),
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Row(
      children: [
        Expanded(
          child: TextField(
            decoration: InputDecoration(
              hintText: '🔍 Cari Nama Warga...',
              hintStyle: const TextStyle(color: AppColors.textGray, fontSize: 14),
              prefixIcon: const Icon(Icons.search, color: AppColors.textGray),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(vertical: 0),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(color: AppColors.divider),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(color: AppColors.divider),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        OutlinedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.sort, size: 18),
          label: const Text('Urutkan'),
          style: OutlinedButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: AppColors.textDark,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            side: const BorderSide(color: AppColors.divider),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
        )
      ],
    );
  }

  Widget _buildTagihanList() {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _tagihanList.length,
      itemBuilder: (context, index) {
        final item = _tagihanList[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          elevation: 1,
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: const BorderSide(color: AppColors.divider),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      backgroundColor: AppColors.primary.withOpacity(0.1),
                      radius: 20,
                      child: Text(
                        '${index + 1}',
                        style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.primary),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item['nama'],
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textDark),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              const Icon(Icons.location_on_outlined, size: 14, color: AppColors.textGray),
                              const SizedBox(width: 4),
                              Text(item['alamat'], style: const TextStyle(color: AppColors.textGray, fontSize: 13)),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              const Icon(Icons.calendar_today_outlined, size: 14, color: AppColors.textGray),
                              const SizedBox(width: 4),
                              Text('Periode: ${item['periode']}', style: const TextStyle(color: AppColors.textGray, fontSize: 13)),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          item['tunggakan'],
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: item['isLunas'] ? AppColors.textGray : Colors.red,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: item['statusColor'].withOpacity(0.1),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                item['isLunas'] ? Icons.check_circle : Icons.warning_rounded,
                                size: 12,
                                color: item['statusColor'],
                              ),
                              const SizedBox(width: 4),
                              Text(
                                item['status'],
                                style: TextStyle(
                                  color: item['statusColor'],
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const Divider(height: 1),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: Icon(item['isLunas'] ? Icons.add : Icons.payments_outlined, size: 18),
                    label: Text(item['isLunas'] ? 'BAYAR MUKA (DEPOSIT)' : 'BAYAR TAGIHAN'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: item['isLunas'] ? Colors.white : AppColors.primary,
                      foregroundColor: item['isLunas'] ? AppColors.primary : Colors.white,
                      elevation: item['isLunas'] ? 0 : 2,
                      side: item['isLunas'] ? const BorderSide(color: AppColors.primary) : null,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
