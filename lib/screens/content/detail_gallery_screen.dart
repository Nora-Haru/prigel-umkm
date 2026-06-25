import 'package:flutter/material.dart';
import '../../config/theme.dart';
import '../../config/data_dummy.dart';
import 'detail_umkm_screen.dart'; // Import untuk navigasi ke profil

class DetailGalleryScreen extends StatelessWidget {
  final Map<String, dynamic> galleryItem;

  const DetailGalleryScreen({super.key, required this.galleryItem});

  @override
  Widget build(BuildContext context) {
    bool isVideo = galleryItem['type'] == 'Video';

    return Scaffold(
      backgroundColor: Colors.black,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          // 1. MAIN CONTENT (Image/Thumbnail Video)
          InteractiveViewer(
            child: Image.network(
              galleryItem['image'],
              fit: BoxFit.contain,
              errorBuilder: (ctx, err, _) => const Center(
                child: Icon(Icons.broken_image, color: Colors.white),
              ),
            ),
          ),

          // Play Button Overlay jika Video
          if (isVideo)
            Center(
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.5),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.play_arrow,
                  color: Colors.white,
                  size: 50,
                ),
              ),
            ),

          // 2. BOTTOM INFO PANEL
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.fromLTRB(20, 40, 20, 20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.9),
                    Colors.transparent,
                  ],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Judul & Tipe
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: PrigelTheme.primaryBlue,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          galleryItem['type'].toUpperCase(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      const Icon(
                        Icons.favorite,
                        color: Colors.redAccent,
                        size: 16,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        galleryItem['likes'],
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    galleryItem['title'],
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 15),

                  // CREATOR SECTION (Clickable)
                  InkWell(
                    onTap: () =>
                        _navigateToUmkm(context, galleryItem['creator']),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 20,
                          backgroundImage: NetworkImage(
                            "https://i.pravatar.cc/150?u=${galleryItem['creator']}",
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                galleryItem['creator'],
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              Text(
                                galleryItem['social'],
                                style: const TextStyle(
                                  color: Colors.grey,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                        OutlinedButton(
                          onPressed: () =>
                              _navigateToUmkm(context, galleryItem['creator']),
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Colors.white),
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                            visualDensity: VisualDensity.compact,
                          ),
                          child: const Text("Kunjungi"),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Helper untuk mencari UMKM dan Navigasi
  void _navigateToUmkm(BuildContext context, String creatorName) {
    // 1. Cari data UMKM di DataDummy yang namanya mirip dengan creator
    // (Logic pencarian sederhana: contains)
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

      // 2. Jika ketemu, navigasi
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => DetailUmkmScreen(umkmData: umkmData)),
      );
    } catch (e) {
      // 3. Jika tidak ketemu (karena data dummy tidak sinkron), tampilkan pesan
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Profil UMKM '$creatorName' belum tersedia di direktori.",
          ),
          backgroundColor: Colors.grey,
        ),
      );
    }
  }
}
