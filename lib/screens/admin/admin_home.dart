import 'package:flutter/material.dart';
import '../../config/theme.dart';

class AdminHomeScreen extends StatefulWidget {
  const AdminHomeScreen({super.key});

  @override
  State<AdminHomeScreen> createState() => _AdminHomeScreenState();
}

class _AdminHomeScreenState extends State<AdminHomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text(
          "Admin PLUT",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          labelColor: PrigelTheme.primaryBlue,
          unselectedLabelColor: Colors.grey,
          indicatorColor: PrigelTheme.primaryBlue,
          tabs: const [
            Tab(text: "Verifikasi UMKM"),
            Tab(text: "Kelola Konten"),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.red),
            onPressed: () => Navigator.pushReplacementNamed(context, '/login'),
          ),
        ],
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // TAB 1: VERIFIKASI
          _buildVerificationList(),

          // TAB 2: KELOLA KONTEN (Placeholder)
          const Center(child: Text("Fitur Broadcast & Banner")),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        label: const Text("Broadcast Info"),
        icon: const Icon(Icons.campaign),
        backgroundColor: PrigelTheme.primaryBlue,
      ),
    );
  }

  Widget _buildVerificationList() {
    // Data Dummy Pengajuan
    final List<Map<String, String>> pendingList = [
      {
        "name": "Keripik Tempe Bu Noer",
        "owner": "Nurhayati",
        "date": "10 Jan 2026",
        "status": "Baru",
      },
      {
        "name": "Kopi Tubruk Pacitan",
        "owner": "Bambang S",
        "date": "09 Jan 2026",
        "status": "Review",
      },
      {
        "name": "Batik Tulis Srikandi",
        "owner": "Sri Wahyuni",
        "date": "08 Jan 2026",
        "status": "Baru",
      },
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: pendingList.length,
      itemBuilder: (context, index) {
        final item = pendingList[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.orange[50],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        item['status']!,
                        style: const TextStyle(
                          color: Colors.orange,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Text(
                      item['date']!,
                      style: const TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  item['name']!,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Text(
                  "Pemilik: ${item['owner']}",
                  style: const TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 16),
                const Divider(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    OutlinedButton(
                      onPressed: () {},
                      child: const Text("Lihat Berkas"),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("UMKM Diverifikasi!")),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                      ),
                      child: const Text("Setujui"),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
