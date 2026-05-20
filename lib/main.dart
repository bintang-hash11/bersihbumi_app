import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'utils/colors.dart';
import 'screens/home_screen.dart';
import 'screens/layanan_harga_screen.dart';
import 'screens/edukasi_screen.dart';
import 'screens/transparansi_screen.dart';
import 'screens/tentang_kami_screen.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'widgets/bottom_navbar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bersih Bumi',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          primary: AppColors.primary,
          secondary: AppColors.accent,
          background: AppColors.background,
        ),
        useMaterial3: true,
        textTheme: GoogleFonts.plusJakartaSansTextTheme(
          Theme.of(context).textTheme,
        ),
        scaffoldBackgroundColor: AppColors.background,
      ),
      home: const MainShell(),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _selectedIndex = 0;
  bool _isLoggedIn = false;
  String _userName = '';
  String _userEmail = '';

  void _onTabChanged(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  final List<String> _titles = const [
    'Bersih Bumi',
    'Layanan & Harga',
    'Informasi & Edukasi',
    'Transparansi Data',
    'Tentang Kami',
  ];

  Widget _getScreen(int index) {
    switch (index) {
      case 0:
        return HomeScreen(
          onTabSelected: _onTabChanged,
          isLoggedIn: _isLoggedIn,
          userName: _userName,
          onLoginRequested: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => LoginScreen(
                  onLoginSuccess: (name, email) {
                    setState(() {
                      _isLoggedIn = true;
                      _userName = name;
                      _userEmail = email;
                    });
                  },
                ),
              ),
            );
          },
          onRegisterRequested: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => RegisterScreen(
                  onRegisterSuccess: (name, email) {
                    setState(() {
                      _isLoggedIn = true;
                      _userName = name;
                      _userEmail = email;
                    });
                  },
                ),
              ),
            );
          },
        );
      case 1:
        return LayananHargaScreen(onTabSelected: _onTabChanged);
      case 2:
        return EdukasiScreen(onTabSelected: _onTabChanged);
      case 3:
        return TransparansiScreen(onTabSelected: _onTabChanged);
      case 4:
        return TentangKamiScreen(onTabSelected: _onTabChanged);
      default:
        return const HomeScreen();
    }
  }

  void _showLogoutBottomSheet() {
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
              children: [
                const Icon(Icons.logout, size: 48, color: Colors.red),
                const SizedBox(height: 16),
                const Text(
                  'Keluar dari Akun',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textDark),
                ),
                const SizedBox(height: 8),
                Text(
                  'Apakah Anda yakin ingin keluar dari akun $_userName ($_userEmail)?',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: AppColors.textGray),
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: AppColors.divider),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        ),
                        child: const Text('Batal', style: TextStyle(color: AppColors.textDark)),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                          setState(() {
                            _isLoggedIn = false;
                            _userName = '';
                            _userEmail = '';
                          });
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Anda telah berhasil keluar akun.')),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        ),
                        child: const Text('Keluar'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'assets/images/logo.png',
              height: 24,
              width: 24,
            ),
            const SizedBox(width: 8),
            Text(
              _titles[_selectedIndex],
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: AppColors.primaryDark,
                fontSize: 18,
              ),
            ),
          ],
        ),
        centerTitle: true,
        backgroundColor: AppColors.surface,
        elevation: 0,
        scrolledUnderElevation: 1,
        actions: [
          if (_isLoggedIn) ...[
            InkWell(
              onTap: _showLogoutBottomSheet,
              borderRadius: BorderRadius.circular(20),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircleAvatar(
                      radius: 14,
                      backgroundColor: const Color(0xFF10B981),
                      child: Text(
                        _userName.length >= 2
                            ? _userName.substring(0, 2).toUpperCase()
                            : (_userName.isNotEmpty ? _userName.substring(0, 1).toUpperCase() : 'U'),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      _userName,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primaryDark,
                      ),
                    ),
                    const Icon(
                      Icons.keyboard_arrow_down,
                      size: 16,
                      color: AppColors.textGray,
                    ),
                  ],
                ),
              ),
            ),
          ] else ...[
            IconButton(
              icon: const Icon(Icons.account_circle_outlined, color: AppColors.primaryDark),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => LoginScreen(
                      onLoginSuccess: (name, email) {
                        setState(() {
                          _isLoggedIn = true;
                          _userName = name;
                          _userEmail = email;
                        });
                      },
                    ),
                  ),
                );
              },
            ),
          ],
          IconButton(
            icon: const Icon(Icons.notifications_none, color: AppColors.primaryDark),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Belum ada notifikasi baru.')),
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: _getScreen(_selectedIndex),
      bottomNavigationBar: CustomBottomNavbar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _onTabChanged,
      ),
    );
  }
}