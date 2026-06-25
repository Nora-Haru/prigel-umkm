import 'package:flutter/material.dart';

class CustomerChatScreen extends StatelessWidget {
  const CustomerChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Chat Pelanggan"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: ListView.separated(
        itemCount: 5,
        separatorBuilder: (c, i) => const Divider(height: 1),
        itemBuilder: (context, index) {
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.blue[100],
              child: Text("U${index + 1}"),
            ),
            title: Text(
              "User Pembeli ${index + 1}",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: const Text("Apakah stok barang ini masih ada gan?"),
            trailing: const Text(
              "10:30",
              style: TextStyle(fontSize: 11, color: Colors.grey),
            ),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Masuk ke ruang chat...")),
              );
            },
          );
        },
      ),
    );
  }
}
