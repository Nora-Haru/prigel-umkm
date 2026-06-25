import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:prigel_umkm/screens/onboarding_screen.dart';
import '../config/theme.dart';
import '../config/data_dummy.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late String _randomTip;
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _randomTip = DataDummy.tips[Random().nextInt(DataDummy.tips.length)];

    _animationController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..forward();

    // Memanggil fungsi navigasi dengan Async/Await 5 detik
    _startSplashTimer();
  }

  // Fungsi Async untuk delay 5 detik
  Future<void> _startSplashTimer() async {
    await Future.delayed(const Duration(seconds: 5));
    if (mounted) {
      // UBAH DARI '/login' MENJADI OnboardingScreen()
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const OnboardingScreen()),
      );
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Background Putih Bersih
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(30.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ScaleTransition(
                  scale: _animationController,
                  child: Image.asset(
                    'assets/icons/ic_launcher.png', // Path Icons (Plural) & Transparan
                    width: 200,
                    height: 200,
                  ),
                ),
                const SizedBox(height: 24),
                FadeTransition(
                  opacity: _animationController,
                  child: Column(
                    children: [
                      Text(
                        "PRIGEL",
                        style: GoogleFonts.montserrat(
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                          color: PrigelTheme
                              .primaryBlue, // Teks Biru (Kontras dengan BG Putih)
                          letterSpacing: 2,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "Platform Riset & Gerai Ekonomi Lokal Pacitan",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(
                          color: Colors.grey[600], // Teks Abu-abu
                          fontSize: 14,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                const CircularProgressIndicator(
                  color: PrigelTheme.accentOrange,
                  strokeWidth: 3,
                ),
                const SizedBox(height: 40),

                // Tips Container (Desain Baru: Kotak Biru Solid)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: PrigelTheme.primaryBlue, // Background Biru
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: PrigelTheme.primaryBlue.withValues(alpha: 0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      const Text(
                        "TIPS HARI INI",
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.5,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _randomTip,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(
                          color: Colors.white, // Teks Putih
                          fontSize: 13,
                          height: 1.5,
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
    );
  }
}
