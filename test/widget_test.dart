import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:async';
import 'dart:math';

void main() {
  runApp(const PrigelApp());
}

class PrigelApp extends StatelessWidget {
  const PrigelApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PRIGEL Pacitan',
      theme: ThemeData(
        primaryColor: const Color(0xFF1565C0), // Pacitan Deep Ocean
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1565C0),
          secondary: const Color(0xFFFFA726), // Sunrise Orange
        ),
        useMaterial3: true,
        textTheme: GoogleFonts.poppinsTextTheme(),
        scaffoldBackgroundColor: const Color(0xFFF5F7FA),
      ),
      home: const SplashScreen(), // Mulai dari Splash Screen
    );
  }
}

// --- 1. SPLASH SCREEN DENGAN TIPS EDUKASI ---
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  // Database Tips Edukasi (Unsur Pendidikan Informatika)
  final List<String> tips = [
    "Tips: Foto produk dengan cahaya matahari alami agar terlihat segar.",
    "Info: NIB adalah langkah awal usaha Anda diakui negara.",
    "Tips: Balas chat pelanggan dengan ramah untuk rating bintang 5.",
    "Tahukah Anda? PLUT Pacitan menyediakan studio foto gratis!",
  ];

  late String randomTip;

  @override
  void initState() {
    super.initState();
    // Acak tips setiap kali buka aplikasi
    randomTip = tips[Random().nextInt(tips.length)];

    // Simulasi Loading 3 Detik lalu pindah ke Login
    Timer(const Duration(seconds: 4), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1565C0),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Logo Placeholder
              const Icon(Icons.storefront, size: 80, color: Colors.white),
              const SizedBox(height: 20),
              Text(
                "PRIGEL PACITAN",
                style: GoogleFonts.montserrat(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 50),
              const CircularProgressIndicator(color: Colors.orange),
              const SizedBox(height: 30),
              // Menampilkan Tips
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  randomTip,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// --- 2. HALAMAN LOGIN & PILIH ROLE ---
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: const EdgeInsets.all(24),
        width: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: NetworkImage(
              "https://images.unsplash.com/photo-1596464716127-f2a82984de30?q=80&w=2070&auto=format&fit=crop",
            ), // Gambar Batik/Pacitan
            fit: BoxFit.cover,
            opacity: 0.1,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              "Sugeng Rawuh!",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1565C0),
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "Platform Digital UMKM Pacitan",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 40),

            // Tombol Mitra UMKM (Masuk ke Dashboard Admin lama)
            ElevatedButton.icon(
              icon: const Icon(Icons.store),
              label: const Text("Masuk sebagai Mitra UMKM"),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1565C0),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const UmkmHomeScreen(),
                  ),
                );
              },
            ),
            const SizedBox(height: 15),

            // Tombol User/Guest (Masuk ke Tampilan Mewah)
            OutlinedButton.icon(
              icon: const Icon(Icons.person_outline),
              label: const Text("Masuk sebagai Pembeli / Tamu"),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                side: const BorderSide(color: Color(0xFF1565C0)),
              ),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const PublicHomeScreen(role: 'Guest'),
                  ),
                );
              },
            ),

            const SizedBox(height: 30),
            const Text(
              "Belum punya akun? Daftar Sekarang",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.orange,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- 3. PUBLIC HOME SCREEN (TAMPILAN MEWAH / GUILD MARKET) ---
class PublicHomeScreen extends StatelessWidget {
  final String role; // 'Guest' atau 'User'
  const PublicHomeScreen({super.key, required this.role});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Galeri Pacitan",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(
              "Temukan produk lokal terbaik",
              style: TextStyle(fontSize: 12),
            ),
          ],
        ),
        actions: [
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
          IconButton(
            icon: const Icon(Icons.shopping_bag_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // A. Banner Carousel (Berita PLUT / Promo)
            SizedBox(
              height: 180,
              child: PageView(
                children: [
                  _PromoBanner(
                    color: Colors.blue[800]!,
                    title: "Pekan Batik Pacitan",
                    subtitle: "Diskon hingga 50% produk fashion",
                  ),
                  _PromoBanner(
                    color: Colors.orange[700]!,
                    title: "Festival Kuliner",
                    subtitle: "Cicipi Sale Pisang terbaik!",
                  ),
                  _PromoBanner(
                    color: Colors.green[700]!,
                    title: "Workshop PLUT",
                    subtitle: "Gratis untuk member baru",
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // B. Kategori (Horizontal Scroll)
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                "Kategori Pilihan",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),
            const SizedBox(height: 10),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: const [
                  _CategoryChip(icon: Icons.restaurant, label: "Kuliner"),
                  _CategoryChip(icon: Icons.checkroom, label: "Fashion"),
                  _CategoryChip(icon: Icons.brush, label: "Kriya"),
                  _CategoryChip(icon: Icons.spa, label: "Jasa"),
                  _CategoryChip(icon: Icons.agriculture, label: "Agro"),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // C. Produk Unggulan (Grid Mewah)
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Rekomendasi Minggu Ini",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  Text("Lihat Semua", style: TextStyle(color: Colors.blue)),
                ],
              ),
            ),
            const SizedBox(height: 10),

            // Grid Produk
            GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.75, // Membuat kartu memanjang ke bawah
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
              ),
              itemCount: 4,
              itemBuilder: (context, index) {
                return _ProductCard(index: index);
              },
            ),

            // D. Upgrade Banner (Upselling untuk User menjadi Mitra)
            if (role == 'User' || role == 'Guest')
              Container(
                margin: const EdgeInsets.all(20),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF263238), Color(0xFF455A64)],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.rocket_launch,
                      color: Colors.orange,
                      size: 30,
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Punya Usaha Sendiri?",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "Gabung jadi Mitra PLUT sekarang!",
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                      ),
                      onPressed: () {},
                      child: const Text("Daftar"),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: 0,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.search), label: 'Cari'),
          NavigationDestination(
            icon: Icon(Icons.favorite_border),
            label: 'Wishlist',
          ),
          NavigationDestination(icon: Icon(Icons.person), label: 'Akun'),
        ],
      ),
    );
  }
}

// --- 4. WIDGET PENDUKUNG UNTUK PUBLIC HOME ---

class _PromoBanner extends StatelessWidget {
  final Color color;
  final String title;
  final String subtitle;

  const _PromoBanner({
    required this.color,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white24,
              borderRadius: BorderRadius.circular(4),
            ),
            child: const Text(
              "Info Terkini",
              style: TextStyle(color: Colors.white, fontSize: 10),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(subtitle, style: const TextStyle(color: Colors.white70)),
        ],
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _CategoryChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 15),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.grey.withValues(alpha: 0.2)),
            ),
            child: Icon(icon, color: const Color(0xFF1565C0)),
          ),
          const SizedBox(height: 5),
          Text(label, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  final int index;
  const _ProductCard({required this.index});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.grey.withValues(alpha: 0.1), blurRadius: 5),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Gambar Produk
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(12),
                ),
              ),
              child: Center(
                child: Icon(Icons.image, size: 50, color: Colors.grey[400]),
              ),
            ),
          ),
          // Detail
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  index % 2 == 0 ? "Sale Pisang Manis" : "Batik Tulis Pace",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  index % 2 == 0 ? "Toko Bu Susi" : "Batik Arum",
                  style: const TextStyle(fontSize: 10, color: Colors.grey),
                ),
                const SizedBox(height: 5),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      index % 2 == 0 ? "Rp 15.000" : "Rp 150.000",
                      style: const TextStyle(
                        color: Colors.orange,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Icon(
                      Icons.add_shopping_cart,
                      size: 18,
                      color: Color(0xFF1565C0),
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
}

// --- 5. UMKM HOME SCREEN (Yang tadi kamu buat, disimpan disini) ---
class UmkmHomeScreen extends StatelessWidget {
  const UmkmHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard Mitra"),
        backgroundColor: Colors.white,
      ),
      body: const Center(
        child: Text("Ini Tampilan Admin UMKM (Design Sebelumnya)"),
      ),
      // Disini bisa kamu paste kode _HeaderSection, _QuestCard dll yang tadi
    );
  }
}
