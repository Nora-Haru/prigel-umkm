import 'package:flutter/material.dart';
import '../../config/theme.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tentang PRIGEL"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: PrigelTheme.primaryBlue.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Image.asset(
                "assets/icons/ic_launcher.png",
                width: 250,
                height: 250,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "PRIGEL PACITAN",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
              ),
            ),
            const Text(
              "Versi 3.0.1 (Beta)",
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 40),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 40),
              child: Text(
                "Aplikasi inovasi untuk mendukung digitalisasi UMKM di Kabupaten Pacitan. \n\nDikembangkan oleh Mahasiswa STKIP PGRI Pacitan berkolaborasi dengan PLUT KUMKM.",
                textAlign: TextAlign.center,
                style: TextStyle(height: 1.5),
              ),
            ),

            const Spacer(),
            const Text(
              "© 2025 PLUT Pacitan",
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
