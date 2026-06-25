import 'package:flutter/material.dart';
import '../../config/theme.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notifPromo = true;
  bool _notifChat = true;
  bool _darkMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text(
          "Pengaturan",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // SEKSI 1: AKUN
          _buildSectionHeader("Akun Saya"),
          _buildSettingsTile(Icons.person_outline, "Edit Profil", onTap: () {}),
          _buildSettingsTile(
            Icons.lock_outline,
            "Ubah Kata Sandi",
            onTap: () {},
          ),
          _buildSettingsTile(
            Icons.location_on_outlined,
            "Alamat Tersimpan",
            onTap: () {},
          ),
          _buildSettingsTile(
            Icons.credit_card,
            "Rekening Bank / E-Wallet",
            onTap: () {},
          ),

          const SizedBox(height: 20),

          // SEKSI 2: TAMPILAN & BAHASA
          _buildSectionHeader("Preferensi"),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                SwitchListTile(
                  title: const Text(
                    "Mode Gelap",
                    style: TextStyle(fontWeight: FontWeight.w500),
                  ),
                  secondary: const Icon(
                    Icons.dark_mode_outlined,
                    color: Colors.grey,
                  ),
                  activeThumbColor: PrigelTheme.primaryBlue,
                  value: _darkMode,
                  onChanged: (val) => setState(() => _darkMode = val),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.language, color: Colors.grey),
                  title: const Text(
                    "Bahasa",
                    style: TextStyle(fontWeight: FontWeight.w500),
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "Indonesia",
                        style: TextStyle(color: Colors.grey[600], fontSize: 13),
                      ),
                      const Icon(Icons.chevron_right, color: Colors.grey),
                    ],
                  ),
                  onTap: () {},
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // SEKSI 3: NOTIFIKASI
          _buildSectionHeader("Notifikasi"),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                SwitchListTile(
                  title: const Text(
                    "Promo & Diskon",
                    style: TextStyle(fontWeight: FontWeight.w500),
                  ),
                  secondary: const Icon(
                    Icons.local_offer_outlined,
                    color: Colors.grey,
                  ),
                  activeThumbColor: PrigelTheme.primaryBlue,
                  value: _notifPromo,
                  onChanged: (val) => setState(() => _notifPromo = val),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  title: const Text(
                    "Chat Penjual",
                    style: TextStyle(fontWeight: FontWeight.w500),
                  ),
                  secondary: const Icon(
                    Icons.chat_bubble_outline,
                    color: Colors.grey,
                  ),
                  activeThumbColor: PrigelTheme.primaryBlue,
                  value: _notifChat,
                  onChanged: (val) => setState(() => _notifChat = val),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // SEKSI 4: LAINNYA
          _buildSectionHeader("Lainnya"),
          _buildSettingsTile(
            Icons.description_outlined,
            "Syarat & Ketentuan",
            onTap: () {},
          ),
          _buildSettingsTile(
            Icons.privacy_tip_outlined,
            "Kebijakan Privasi",
            onTap: () {},
          ),

          const SizedBox(height: 30),
          Center(
            child: Text(
              "Versi Aplikasi 3.0.1",
              style: TextStyle(color: Colors.grey[400], fontSize: 12),
            ),
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.grey[600],
          fontSize: 13,
        ),
      ),
    );
  }

  Widget _buildSettingsTile(
    IconData icon,
    String title, {
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 1),
      decoration: const BoxDecoration(color: Colors.white),
      child: ListTile(
        leading: Icon(icon, color: Colors.grey),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
        trailing: const Icon(Icons.chevron_right, color: Colors.grey),
        onTap: onTap,
      ),
    );
  }
}
