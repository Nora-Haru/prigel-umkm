import 'package:flutter/material.dart';
import '../../config/theme.dart';
import '../umkm/dashboard_mitra.dart';
import '../umkm/daftar_umkm_screen.dart'; // Import Screen Daftar
// Import Halaman Lain
import '../account/settings_screen.dart';
import '../account/help_screen.dart';
import '../account/about_screen.dart';

class AccountScreen extends StatelessWidget {
  final String role; // 'Mitra', 'Guest', 'CalonMitra'

  const AccountScreen({super.key, required this.role});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // --- HEADER DINAMIS ---
            _buildHeader(context),

            const SizedBox(height: 20),

            // --- AREA MENU UTAMA (BERUBAH SESUAI ROLE) ---
            if (role == 'Mitra')
              _buildMitraMenu(context)
            else if (role == 'CalonMitra')
              _buildCalonMitraStatus(context)
            else
              _buildGuestRegistration(context),

            const SizedBox(height: 20),

            // --- MENU UMUM (TETAP) ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Menu Akun",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: [
                        _buildMenuTile(
                          context,
                          Icons.settings_outlined,
                          "Pengaturan",
                          const SettingsScreen(),
                        ),
                        const Divider(height: 1, indent: 60),
                        _buildMenuTile(
                          context,
                          Icons.help_outline,
                          "Bantuan & FAQ",
                          const HelpScreen(),
                        ),
                        const Divider(height: 1, indent: 60),
                        _buildMenuTile(
                          context,
                          Icons.info_outline,
                          "Tentang PRIGEL",
                          const AboutScreen(),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 25),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: ListTile(
                      leading: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.red[50],
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.logout,
                          color: Colors.red,
                          size: 20,
                        ),
                      ),
                      title: const Text(
                        "Keluar Aplikasi",
                        style: TextStyle(
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      onTap: () =>
                          Navigator.pushReplacementNamed(context, '/login'),
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 1. WIDGET HEADER
  Widget _buildHeader(BuildContext context) {
    String name = "Pengunjung";
    String label = "Guest Mode";
    Color labelColor = Colors.grey;
    Color labelBg = Colors.grey[100]!;

    if (role == 'Mitra') {
      name = "Pak Budi Santoso";
      label = "Mitra Terverifikasi";
      labelColor = Colors.green;
      labelBg = Colors.green[50]!;
    } else if (role == 'CalonMitra') {
      name = "Pak Budi (Menunggu)";
      label = "Verifikasi Berkas";
      labelColor = Colors.orange;
      labelBg = Colors.orange[50]!;
    }

    return Container(
      padding: const EdgeInsets.only(top: 60, bottom: 30, left: 20, right: 20),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
      ),
      child: Row(
        children: [
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: PrigelTheme.primaryBlue, width: 2),
              shape: BoxShape.circle,
            ),
            child: CircleAvatar(
              radius: 40,
              backgroundColor: Colors.grey[200],
              child: Icon(Icons.person, size: 40, color: Colors.grey[400]),
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: labelBg,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    label,
                    style: TextStyle(
                      color: labelColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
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

  // 2. WIDGET MENU MITRA (SUDAH JADI)
  Widget _buildMitraMenu(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: InkWell(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const DashboardMitraScreen()),
        ),
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [PrigelTheme.primaryBlue, Color(0xFF42A5F5)],
            ),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: PrigelTheme.primaryBlue.withValues(alpha: 0.3),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: const Row(
            children: [
              Icon(Icons.storefront, color: Colors.white, size: 36),
              SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Dashboard UMKM",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    Text(
                      "Kelola produk, pesanan & laporan",
                      style: TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_ios, color: Colors.white, size: 18),
            ],
          ),
        ),
      ),
    );
  }

  // 3. WIDGET GUEST (DAFTAR UMKM)
  Widget _buildGuestRegistration(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: InkWell(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const DaftarUmkmScreen()),
        ),
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [PrigelTheme.accentOrange, Colors.orangeAccent],
            ),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.orange.withValues(alpha: 0.3),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.rocket_launch,
                  color: Colors.white,
                  size: 28,
                ),
              ),
              const SizedBox(width: 15),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Daftarkan UMKM Anda",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    Text(
                      "Gabung mitra PLUT & nikmati fasilitas eksklusif.",
                      style: TextStyle(color: Colors.white, fontSize: 13),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios,
                color: Colors.white,
                size: 18,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 4. WIDGET CALON MITRA (STATUS TRACKER)
  Widget _buildCalonMitraStatus(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.orange.withValues(alpha: 0.3)),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withValues(alpha: 0.05),
              blurRadius: 10,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.access_time_filled, color: Colors.orange),
                SizedBox(width: 10),
                Text(
                  "Status Pendaftaran",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ],
            ),
            const SizedBox(height: 20),
            // Progress Steps
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildStepIcon(Icons.assignment, "Diajukan", true, true),
                _buildStepLine(true),
                _buildStepIcon(
                  Icons.manage_search,
                  "Verifikasi",
                  true,
                  true,
                ), // Current Stage
                _buildStepLine(false),
                _buildStepIcon(Icons.verified, "Disetujui", false, false),
              ],
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.orange[50],
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                "Berkas Anda sedang diverifikasi oleh Konsultan PLUT. Harap menunggu maksimal 3x24 Jam.",
                style: TextStyle(fontSize: 12, color: Colors.orange),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStepIcon(
    IconData icon,
    String label,
    bool isActive,
    bool isCompleted,
  ) {
    return Column(
      children: [
        CircleAvatar(
          backgroundColor: isActive
              ? PrigelTheme.accentOrange
              : Colors.grey[200],
          radius: 18,
          child: Icon(
            icon,
            size: 18,
            color: isActive ? Colors.white : Colors.grey,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            color: isActive ? Colors.black : Colors.grey,
            fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    );
  }

  Widget _buildStepLine(bool isActive) {
    return Expanded(
      child: Container(
        height: 2,
        color: isActive ? PrigelTheme.accentOrange : Colors.grey[300],
      ),
    );
  }

  Widget _buildMenuTile(
    BuildContext context,
    IconData icon,
    String title,
    Widget destination,
  ) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: PrigelTheme.primaryBlue.withValues(alpha: 0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: PrigelTheme.primaryBlue, size: 22),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      trailing: const Icon(
        Icons.arrow_forward_ios,
        size: 16,
        color: Colors.grey,
      ),
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => destination),
      ),
    );
  }
}
