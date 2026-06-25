import 'package:flutter/material.dart';
import '../../config/data_dummy.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Notifikasi",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        foregroundColor: Colors.black,
      ),
      body: ListView.separated(
        itemCount: DataDummy.notifications.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final notif = DataDummy.notifications[index];
          IconData icon;
          Color color;

          // Logika Ikon berdasarkan tipe notifikasi
          if (notif['type'] == 'order') {
            icon = Icons.shopping_bag;
            color = Colors.blue;
          } else if (notif['type'] == 'promo') {
            icon = Icons.local_offer;
            color = Colors.orange;
          } else {
            icon = Icons.info;
            color = Colors.grey;
          }

          return ListTile(
            leading: CircleAvatar(
              backgroundColor: color.withValues(alpha: 0.1),
              child: Icon(icon, color: color, size: 20),
            ),
            title: Text(
              notif['title']!,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 4.0),
              child: Text(notif['body']!, style: const TextStyle(fontSize: 12)),
            ),
            trailing: Text(
              notif['time']!,
              style: const TextStyle(fontSize: 10, color: Colors.grey),
            ),
            onTap: () {}, // Bisa ditambah navigasi detail notif
          );
        },
      ),
    );
  }
}
