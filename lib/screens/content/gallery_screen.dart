import 'package:flutter/material.dart';
import '../../config/theme.dart';
import '../../config/data_dummy.dart';
import 'detail_gallery_screen.dart'; // Import Halaman Detail Galeri
import 'detail_umkm_screen.dart'; // Import Halaman Detail UMKM

class GalleryScreen extends StatelessWidget {
  const GalleryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) {
            return [
              SliverAppBar(
                title: const Text(
                  "GALERI UMKM",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
                centerTitle: true,
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
                elevation: 0,
                floating: true,
                pinned: true,
                bottom: TabBar(
                  indicatorColor: PrigelTheme.primaryBlue,
                  indicatorSize: TabBarIndicatorSize.label,
                  labelColor: Colors.black,
                  unselectedLabelColor: Colors.grey,
                  labelStyle: const TextStyle(fontWeight: FontWeight.bold),
                  tabs: const [
                    Tab(text: "Showcase"),
                    Tab(text: "Video & Reels"),
                    Tab(text: "Portofolio"),
                  ],
                ),
                actions: [
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.camera_alt_outlined),
                  ),
                ],
              ),
            ];
          },
          body: TabBarView(
            children: [
              _buildModernGrid(context, "Foto"),
              _buildModernGrid(context, "Video"),
              _buildModernGrid(context, "Portofolio"),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildModernGrid(BuildContext context, String typeFilter) {
    // Simulasi data filter
    final data = DataDummy.creativeGallery;

    return GridView.builder(
      padding: const EdgeInsets.all(4),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.65,
        crossAxisSpacing: 4,
        mainAxisSpacing: 4,
      ),
      itemCount: data.length,
      itemBuilder: (context, index) {
        final item = data[index];
        final isVideo = item['type'] == 'Video';

        return GestureDetector(
          // KLIK 1: Klik pada Container/Gambar -> Buka Detail Gallery
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => DetailGalleryScreen(galleryItem: item),
              ),
            );
          },
          child: Container(
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(8),
              image: DecorationImage(
                image: NetworkImage(item['image']),
                fit: BoxFit.cover,
                opacity: 0.9,
              ),
            ),
            child: Stack(
              children: [
                // Gradient Overlay
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    height: 100,
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.vertical(
                        bottom: Radius.circular(8),
                      ),
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [
                          Colors.black.withValues(alpha: 0.8),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),

                // Icon Video
                if (isVideo)
                  const Center(
                    child: CircleAvatar(
                      backgroundColor: Colors.black26,
                      radius: 20,
                      child: Icon(Icons.play_arrow, color: Colors.white),
                    ),
                  ),

                // Text Info & Creator Link
                Positioned(
                  bottom: 10,
                  left: 10,
                  right: 10,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item['title'],
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 6),

                      // KLIK 2: Klik Nama Creator -> Buka Profil UMKM
                      // Kita bungkus Row ini dengan GestureDetector terpisah
                      GestureDetector(
                        onTap: () =>
                            _navigateToUmkmProfile(context, item['creator']),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 8,
                              backgroundImage: NetworkImage(
                                "https://i.pravatar.cc/150?u=${item['creator']}",
                              ),
                            ),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Text(
                                item['social'], // Menampilkan username
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 11,
                                  decoration: TextDecoration.underline,
                                ), // Garis bawah menandakan link
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const Icon(
                              Icons.favorite,
                              color: Colors.white,
                              size: 12,
                            ),
                            const SizedBox(width: 2),
                            Text(
                              item['likes'],
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // Helper Navigasi ke Profil UMKM (Sama logikanya dengan di detail gallery)
  void _navigateToUmkmProfile(BuildContext context, String creatorName) {
    try {
      final umkmData = DataDummy.umkmDirectory.firstWhere(
        (element) =>
            element['name'].toString().toLowerCase().contains(
              creatorName.toLowerCase(),
            ) ||
            creatorName.toLowerCase().contains(
              element['name'].toString().toLowerCase(),
            ),
      );
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => DetailUmkmScreen(umkmData: umkmData)),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Profil '$creatorName' tidak ditemukan"),
          duration: const Duration(seconds: 1),
        ),
      );
    }
  }
}
