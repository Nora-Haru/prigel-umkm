import 'package:flutter/material.dart';
import '../../../config/theme.dart';

class ConsultationScreen extends StatelessWidget {
  const ConsultationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Konsultasi Ahli"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            "Pilih Bidang Konsultasi",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 15),
          _buildConsultantCard(
            "Bpk. Hartono",
            "Ahli Pemasaran Digital",
            "Online",
            "https://i.pravatar.cc/150?img=11",
          ),
          _buildConsultantCard(
            "Ibu Sri Wahyuni",
            "Ahli Keuangan & Pajak",
            "Offline",
            "https://i.pravatar.cc/150?img=5",
          ),
          _buildConsultantCard(
            "Mas Dimas",
            "Ahli Desain Kemasan",
            "Online",
            "https://i.pravatar.cc/150?img=3",
          ),
        ],
      ),
    );
  }

  Widget _buildConsultantCard(
    String name,
    String role,
    String status,
    String imgUrl,
  ) {
    bool isOnline = status == "Online";
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.grey.withValues(alpha: 0.05), blurRadius: 5),
        ],
      ),
      child: Row(
        children: [
          Stack(
            children: [
              CircleAvatar(radius: 25, backgroundImage: NetworkImage(imgUrl)),
              if (isOnline)
                Positioned(
                  right: 0,
                  bottom: 0,
                  child: Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: Colors.green,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(
                  role,
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: isOnline ? PrigelTheme.primaryBlue : Colors.grey,
              foregroundColor: Colors.white,
              shape: const CircleBorder(),
              padding: const EdgeInsets.all(10),
            ),
            child: const Icon(Icons.chat_bubble, size: 18),
          ),
        ],
      ),
    );
  }
}
