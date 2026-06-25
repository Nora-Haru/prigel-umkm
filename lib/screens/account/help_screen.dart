import 'package:flutter/material.dart';

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pusat Bantuan"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            "Pertanyaan Populer",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          const SizedBox(height: 15),

          _buildFAQItem(
            "Bagaimana cara mendaftar NIB?",
            "Anda bisa mendaftar NIB melalui menu Klinik Bisnis > Legalitas, lalu ikuti panduan yang tersedia.",
          ),
          _buildFAQItem(
            "Apakah konsultasi di PLUT gratis?",
            "Ya, semua layanan konsultasi bisnis di PLUT Pacitan 100% GRATIS.",
          ),
          _buildFAQItem(
            "Lupa kata sandi akun?",
            "Masuk ke halaman login, klik 'Lupa Password', dan kami akan mengirim link reset ke email Anda.",
          ),
          _buildFAQItem(
            "Bagaimana cara menjadi Mitra Unggulan?",
            "Lengkapi profil usaha, upload minimal 5 produk, dan dapatkan rating rata-rata 4.5.",
          ),

          const SizedBox(height: 30),
          const Text(
            "Hubungi Kami",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          const SizedBox(height: 15),

          _buildContactCard(
            Icons.phone_outlined,
            "WhatsApp Admin",
            "0812-3456-7890",
            Colors.green,
          ),
          _buildContactCard(
            Icons.email_outlined,
            "Email Support",
            "bantuan@plutpacitan.id",
            Colors.red,
          ),
        ],
      ),
    );
  }

  Widget _buildFAQItem(String question, String answer) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: ExpansionTile(
        title: Text(
          question,
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        ),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Text(
              answer,
              style: TextStyle(color: Colors.grey[600], height: 1.5),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactCard(
    IconData icon,
    String title,
    String subtitle,
    Color color,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: color.withValues(alpha: 0.1),
            child: Icon(icon, color: color),
          ),
          const SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
              Text(subtitle, style: const TextStyle(color: Colors.grey)),
            ],
          ),
          const Spacer(),
          const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
        ],
      ),
    );
  }
}
