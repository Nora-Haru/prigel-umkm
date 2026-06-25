import 'package:flutter/material.dart';
import '../../config/theme.dart';

class DetailProductScreen extends StatelessWidget {
  final Map<String, dynamic> product;

  const DetailProductScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    List<String> gallery = product['gallery'] ?? [];
    Map<String, String> socials = product['socials'] ?? {};

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              // --- APP BAR & GAMBAR HEADER ---
              SliverAppBar(
                expandedHeight: 340,
                pinned: true,
                backgroundColor: PrigelTheme.primaryBlue,
                iconTheme: const IconThemeData(color: Colors.white),
                title: Text(
                  product['name'],
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                centerTitle: false,
                actions: [
                  IconButton(
                    icon: const Icon(Icons.share_outlined),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Link produk disalin!")),
                      );
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.favorite_border),
                    onPressed: () {},
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.network(product['image'], fit: BoxFit.cover),
                      const DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.black54,
                              Colors.transparent,
                              Colors.transparent,
                              Colors.black26,
                            ],
                            stops: [0.0, 0.2, 0.7, 1.0],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // --- KONTEN DETAIL (KARTU BIRU) ---
              SliverToBoxAdapter(
                child: Transform.translate(
                  offset: const Offset(0, -30),
                  child: Column(
                    children: [
                      // KARTU INFORMASI UTAMA
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 20),
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: PrigelTheme.primaryBlue,
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: PrigelTheme.primaryBlue.withValues(
                                alpha: 0.3,
                              ),
                              blurRadius: 20,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // === FIX: MENAMBAHKAN JARAK DI SINI ===
                            // Menambahkan ruang kosong di atas Nama Produk agar tidak mepet gambar
                            const SizedBox(height: 22),

                            // Judul Produk
                            Text(
                              product['name'],
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                height: 1.5,
                              ),
                            ),
                            const SizedBox(height: 12),

                            // Tags Kategori & Stok
                            Row(
                              children: [
                                _buildTag(
                                  product['category'],
                                  Colors.white24,
                                  Colors.white,
                                ),
                                const SizedBox(width: 8),
                                _buildTag(
                                  product['stock'],
                                  product['stock'] == 'Tersedia'
                                      ? Colors.greenAccent.withValues(
                                          alpha: 0.2,
                                        )
                                      : Colors.orangeAccent.withValues(
                                          alpha: 0.2,
                                        ),
                                  product['stock'] == 'Tersedia'
                                      ? Colors.greenAccent
                                      : Colors.orangeAccent,
                                ),
                              ],
                            ),

                            const SizedBox(height: 20),
                            const Divider(color: Colors.white24, height: 1),
                            const SizedBox(height: 20),

                            // Info Grid (Rating, Harga, Jam Buka)
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                _buildInfoCol(
                                  "Rating",
                                  "${product['rating']} (${product['reviews']})",
                                  Icons.star,
                                  Colors.amber,
                                ),
                                Container(
                                  width: 1,
                                  height: 30,
                                  color: Colors.white24,
                                ), // Separator
                                _buildInfoCol(
                                  "Harga",
                                  product['price'],
                                  Icons.payments,
                                  Colors.white,
                                ),
                                Container(
                                  width: 1,
                                  height: 30,
                                  color: Colors.white24,
                                ), // Separator
                                _buildInfoCol(
                                  "Buka",
                                  product['openHours'],
                                  Icons.access_time,
                                  Colors.white,
                                ),
                              ],
                            ),

                            const SizedBox(height: 24),
                            // Tombol Lihat Map
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton.icon(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  foregroundColor: PrigelTheme.primaryBlue,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 14,
                                  ),
                                  elevation: 0,
                                ),
                                icon: const Icon(Icons.map_outlined),
                                label: const Text("Lihat Lokasi di Peta"),
                                onPressed: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        "Navigasi ke ${product['location']}",
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),

                      // --- KONTEN BAWAH ---
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 25,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Jarak & Lokasi
                            Row(
                              children: [
                                const Icon(
                                  Icons.location_on,
                                  color: PrigelTheme.primaryBlue,
                                  size: 20,
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    product['location'],
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.grey[200],
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    product['distance'] ?? "Unknown",
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 30),

                            // Galeri Foto
                            if (gallery.isNotEmpty) ...[
                              const Text(
                                "Galeri Foto",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              const SizedBox(height: 12),
                              SizedBox(
                                height: 110,
                                child: ListView.separated(
                                  scrollDirection: Axis.horizontal,
                                  itemCount: gallery.length,
                                  separatorBuilder: (c, i) =>
                                      const SizedBox(width: 12),
                                  itemBuilder: (context, index) {
                                    return ClipRRect(
                                      borderRadius: BorderRadius.circular(12),
                                      child: Image.network(
                                        gallery[index],
                                        width: 150,
                                        fit: BoxFit.cover,
                                      ),
                                    );
                                  },
                                ),
                              ),
                              const SizedBox(height: 30),
                            ],

                            // Deskripsi
                            const Text(
                              "Tentang Produk",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              product['desc'],
                              style: TextStyle(
                                color: Colors.grey[700],
                                height: 1.6,
                                fontSize: 14,
                              ),
                            ),

                            const SizedBox(height: 30),

                            // Hubungi Penjual
                            const Text(
                              "Hubungi Penjual",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 16),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                _buildSocialBtn(
                                  Icons.phone,
                                  "WhatsApp",
                                  Colors.green,
                                  () => _handleSocialClick(
                                    context,
                                    "WhatsApp",
                                    socials['wa'],
                                  ),
                                ),
                                _buildSocialBtn(
                                  Icons.camera_alt,
                                  "Instagram",
                                  Colors.purple,
                                  () => _handleSocialClick(
                                    context,
                                    "Instagram",
                                    socials['ig'],
                                  ),
                                ),
                                _buildSocialBtn(
                                  Icons.language,
                                  "Website",
                                  Colors.blue,
                                  () => _handleSocialClick(
                                    context,
                                    "Website",
                                    socials['web'],
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 100),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          // --- TOMBOL BELI ---
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, -5),
                  ),
                ],
              ),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: PrigelTheme.accentOrange,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 0,
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Pesanan dibuat!")),
                  );
                },
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.shopping_bag_outlined),
                    SizedBox(width: 8),
                    Text(
                      "Pesan Sekarang",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // LOGIKA KLIK SOSMED
  void _handleSocialClick(
    BuildContext context,
    String platform,
    String? value,
  ) {
    if (value != null && value.isNotEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Membuka $platform: $value"),
          behavior: SnackBarBehavior.floating,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Penjual belum mencantumkan $platform"),
          backgroundColor: Colors.grey,
        ),
      );
    }
  }

  // WIDGET HELPERS
  Widget _buildTag(String text, Color bg, Color fg) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: TextStyle(color: fg, fontSize: 11, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildInfoCol(String label, String val, IconData icon, Color color) {
    return Column(
      children: [
        Icon(icon, color: color.withValues(alpha: 0.9), size: 20),
        const SizedBox(height: 6),
        Text(
          val,
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 13,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.7),
            fontSize: 11,
          ),
        ),
      ],
    );
  }

  Widget _buildSocialBtn(
    IconData icon,
    String label,
    Color color,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withValues(alpha: 0.2)),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
