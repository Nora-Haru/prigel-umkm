import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../config/theme.dart';
import 'auth/login_screen.dart'; // Pastikan import login screen benar

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  bool _isTosAccepted = false; // State untuk Checkbox ToS

  // Data Slide Onboarding
  final List<Map<String, dynamic>> _onboardingData = [
    {
      "title": "Selamat Datang di PRIGEL",
      "desc":
          "Platform digital terpadu untuk memajukan UMKM Pacitan. Temukan produk lokal terbaik atau kelola bisnismu dalam satu genggaman.",
      // "icon": Image.asset('assets/icons/ic_launcher.png'),
      "icon": Icons.handshake_outlined,
    },
    {
      "title": "Fitur Bisnis Lengkap",
      "desc":
          "Dari manajemen stok, laporan keuangan, hingga konsultasi legalitas dengan PLUT. Semua alat yang Anda butuhkan untuk naik kelas.",
      "icon": Icons.rocket_launch_rounded,
    },
    {
      "title": "Jelajahi Potensi Lokal",
      "desc":
          "Cari produk unggulan lewat Peta Digital, hubungi penjual via Chat, dan dukung ekonomi lokal Pacitan.",
      "icon": Icons.map_outlined,
    },
    {
      "title": "Mulai Sekarang",
      "desc":
          "Bergabunglah dengan ribuan pelaku usaha dan masyarakat Pacitan lainnya.",
      "icon": Icons.verified_user_outlined,
      "isLast": true, // Penanda slide terakhir
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // 1. SKIP BUTTON (Pojok Kanan Atas)
            if (_currentPage < _onboardingData.length - 1)
              Align(
                alignment: Alignment.topRight,
                child: TextButton(
                  onPressed: () =>
                      _pageController.jumpToPage(_onboardingData.length - 1),
                  child: const Text(
                    "LEWATI",
                    style: TextStyle(
                      color: Colors.grey,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              )
            else
              const SizedBox(height: 48), // Spacer agar layout tidak loncat
            // 2. CAROUSEL CONTENT
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (value) => setState(() => _currentPage = value),
                itemCount: _onboardingData.length,
                itemBuilder: (context, index) {
                  final data = _onboardingData[index];
                  // Jika slide terakhir, tampilkan layout khusus ToS
                  if (data['isLast'] == true) {
                    return _buildLastPage(data);
                  }
                  return _buildRegularPage(data);
                },
              ),
            ),

            // 3. INDICATOR & BUTTONS
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  // Dots Indicator
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      _onboardingData.length,
                      (index) => AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        height: 8,
                        width: _currentPage == index ? 24 : 8,
                        decoration: BoxDecoration(
                          color: _currentPage == index
                              ? PrigelTheme.primaryBlue
                              : Colors.grey[300],
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Tombol Aksi
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: PrigelTheme.primaryBlue,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 0,
                        // Disabled color jika di slide akhir tapi belum centang ToS
                        disabledBackgroundColor: Colors.grey[300],
                      ),
                      // Logika Tombol:
                      // Jika bukan halaman akhir -> Next Page
                      // Jika halaman akhir & ToS oke -> Masuk Login
                      // Jika halaman akhir & ToS belum -> Disable (null)
                      onPressed:
                          (_currentPage == _onboardingData.length - 1 &&
                              !_isTosAccepted)
                          ? null
                          : () {
                              if (_currentPage < _onboardingData.length - 1) {
                                _pageController.nextPage(
                                  duration: const Duration(milliseconds: 300),
                                  curve: Curves.easeInOut,
                                );
                              } else {
                                // Navigasi ke Login Screen (Ganti route stack agar tidak bisa back ke onboarding)
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => const LoginScreen(),
                                  ),
                                );
                              }
                            },
                      child: Text(
                        _currentPage == _onboardingData.length - 1
                            ? "MULAI DENGAN PRIGEL"
                            : "LANJUTKAN",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Layout untuk Slide 1-3
  Widget _buildRegularPage(Map<String, dynamic> data) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(40),
            decoration: BoxDecoration(
              color: PrigelTheme.primaryBlue.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              data['icon'],
              size: 100,
              color: PrigelTheme.primaryBlue,
            ),
          ),
          const SizedBox(height: 40),
          Text(
            data['title'],
            textAlign: TextAlign.center,
            style: GoogleFonts.montserrat(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            data['desc'],
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: Colors.grey[600],
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  // Layout Khusus Slide Terakhir (ToS)
  Widget _buildLastPage(Map<String, dynamic> data) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.security, size: 80, color: PrigelTheme.accentOrange),
          const SizedBox(height: 30),
          Text(
            "Persetujuan Pengguna",
            style: GoogleFonts.montserrat(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            "Sebelum melanjutkan, mohon setujui ketentuan layanan aplikasi PRIGEL.",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey[600]),
          ),
          const SizedBox(height: 30),

          // Kotak Terms of Service Mini
          Container(
            height: 150,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey[50],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey[200]!),
            ),
            child: SingleChildScrollView(
              child: Text(
                "Syarat & Ketentuan Penggunaan PRIGEL:\n\n"
                "1. Data yang Anda masukkan harus benar dan dapat dipertanggungjawabkan.\n"
                "2. Dilarang menjual barang ilegal atau melanggar hukum.\n"
                "3. PLUT Pacitan berhak menonaktifkan akun jika ditemukan pelanggaran.\n"
                "4. Privasi data pengguna dilindungi sesuai undang-undang yang berlaku.\n\n"
                "Dengan mendaftar, Anda menyetujui untuk mendukung ekosistem UMKM Pacitan yang sehat dan kompetitif.",
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[700],
                  height: 1.4,
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Checkbox Persetujuan
          InkWell(
            onTap: () => setState(() => _isTosAccepted = !_isTosAccepted),
            borderRadius: BorderRadius.circular(8),
            child: Row(
              children: [
                Checkbox(
                  value: _isTosAccepted,
                  activeColor: PrigelTheme.primaryBlue,
                  onChanged: (val) => setState(() => _isTosAccepted = val!),
                ),
                const Expanded(
                  child: Text(
                    "Saya telah membaca dan menyetujui Syarat & Ketentuan Layanan.",
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
