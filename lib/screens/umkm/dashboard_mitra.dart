import 'package:flutter/material.dart';
import '../../config/theme.dart';

import 'features/product_management_screen.dart';
import 'features/financial_report_screen.dart';
import 'features/customer_chat_screen.dart';
import 'features/promotion_screen.dart';
import 'features/consultation_screen.dart';
import 'features/legality_screen.dart';

class DashboardMitraScreen extends StatelessWidget {
  const DashboardMitraScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text(
          "Kelola UMKM",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: PrigelTheme.primaryBlue,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          // Switch Buka/Tutup Toko
          Container(
            margin: const EdgeInsets.only(right: 16),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.green,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Row(
              children: [
                Icon(Icons.store, color: Colors.white, size: 16),
                SizedBox(width: 4),
                Text(
                  "BUKA",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. STATISTIK UTAMA (Professional Card)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1565C0), Color(0xFF0D47A1)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: PrigelTheme.primaryBlue.withValues(alpha: 0.4),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Omzet Bulan Ini",
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "Rp 12.500.000",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Visualisasi Grafik Batang Sederhana (Simulasi)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      _buildBarChart(30, "M1"),
                      _buildBarChart(50, "M2"),
                      _buildBarChart(75, "M3"), // Minggu ini tertinggi
                      _buildBarChart(40, "M4"),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // 2. STATUS PESANAN (Pipeline)
            const Text(
              "Status Pesanan",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _buildOrderStatus("3", "Baru", Colors.orange),
                const SizedBox(width: 12),
                _buildOrderStatus("1", "Siap Kirim", Colors.blue),
                const SizedBox(width: 12),
                _buildOrderStatus("8", "Selesai", Colors.green),
              ],
            ),

            const SizedBox(height: 25),

            // 3. MENU FITUR (Grid)
            const Text(
              "Alat Bisnis",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 15),

            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              childAspectRatio: 1.3, // Kotak sedikit melebar
              children: [
                // A. Operasional
                _buildFeatureCard(
                  Icons.inventory_2_outlined,
                  "Manajemen\nProduk",
                  Colors.blue,
                  () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ProductManagementScreen(),
                      ),
                    );
                  },
                ),
                _buildFeatureCard(
                  Icons.pie_chart_outline,
                  "Laporan\nKeuangan",
                  Colors.teal,
                  () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const FinancialReportScreen(),
                      ),
                    );
                  },
                ),
                _buildFeatureCard(
                  Icons.chat_bubble_outline,
                  "Chat\nPelanggan",
                  Colors.purple,
                  () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const CustomerChatScreen(),
                      ),
                    );
                  },
                ),
                _buildFeatureCard(
                  Icons.campaign_outlined,
                  "Promosi\n& Iklan",
                  Colors.orange,
                  () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const PromotionScreen(),
                      ),
                    );
                  },
                ),
                _buildFeatureCard(
                  Icons.support_agent,
                  "Konsultasi\nBisnis",
                  Colors.indigo,
                  () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ConsultationScreen(),
                      ),
                    );
                  },
                ),
                _buildFeatureCard(
                  Icons.verified_user_outlined,
                  "Legalitas\n(NIB/Halal)",
                  Colors.red,
                  () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const LegalityScreen()),
                    );
                  },
                ),
              ],
            ),

            const SizedBox(height: 30),

            // Banner Edukasi Kecil
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.indigo.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.indigo.shade100),
              ),
              child: Row(
                children: [
                  const Icon(Icons.lightbulb, color: Colors.indigo),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      "Stok 'Sale Pisang' menipis. Segera update stok!",
                      style: TextStyle(fontSize: 12, color: Colors.indigo),
                    ),
                  ),
                  TextButton(onPressed: () {}, child: const Text("Update")),
                ],
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // WIDGET: Grafik Batang Simpel
  Widget _buildBarChart(double heightPercent, String label) {
    return Column(
      children: [
        Container(
          width: 40, // Lebar batang
          height: heightPercent, // Tinggi dinamis
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.8),
            borderRadius: BorderRadius.circular(6),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 10),
        ),
      ],
    );
  }

  // WIDGET: Status Pesanan
  Widget _buildOrderStatus(String count, String label, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.withValues(alpha: 0.1)),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withValues(alpha: 0.05),
              blurRadius: 5,
            ),
          ],
        ),
        child: Column(
          children: [
            Text(
              count,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  // WIDGET: Kartu Menu Modern
  Widget _buildFeatureCard(
    IconData icon,
    String label,
    Color color,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withValues(alpha: 0.05),
              blurRadius: 5,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 13,
                height: 1.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
