import 'package:flutter/material.dart';
import 'package:prigel_umkm/screens/admin/admin_home.dart';
import '../../config/theme.dart';
import '../../config/data_dummy.dart'; // Untuk gambar background
import '../main_layout.dart';
import 'register_screen.dart'; // Import register screen

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _isRememberMe = false;
  bool _isObscure = true;

  // Controller untuk menangkap input user
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: SizedBox(
          height: MediaQuery.of(context).size.height,
          child: Stack(
            children: [
              // BACKGROUND IMAGE (Opacity rendah)
              Positioned.fill(
                child: Image.network(
                  DataDummy.imgBatik,
                  fit: BoxFit.cover,
                  color: Colors.white.withValues(alpha: 0.1),
                  colorBlendMode: BlendMode.dstATop,
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // LOGO & HEADER
                    Center(
                      child: Image.asset(
                        "assets/icons/ic_launcher.png",
                        height: 120,
                        width: 120,
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      "Selamat Datang Kembali!",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: PrigelTheme.primaryBlue,
                      ),
                    ),
                    const Text(
                      "Masuk untuk mengelola bisnis atau berbelanja",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey),
                    ),
                    const SizedBox(height: 40),

                    // FORM INPUT: EMAIL / ID PLUT
                    TextFormField(
                      controller: _emailController,
                      decoration: InputDecoration(
                        labelText: "Email / ID PLUT",
                        hintText: "Contoh: 1902001 atau user@mail.com",
                        prefixIcon: const Icon(Icons.badge_outlined),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        filled: true,
                        fillColor: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 16),

                    // FORM INPUT: PASSWORD
                    TextFormField(
                      controller: _passwordController,
                      obscureText: _isObscure,
                      decoration: InputDecoration(
                        labelText: "Kata Sandi",
                        prefixIcon: const Icon(Icons.lock_outline),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _isObscure
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                          onPressed: () =>
                              setState(() => _isObscure = !_isObscure),
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        filled: true,
                        fillColor: Colors.white,
                      ),
                    ),

                    // REMEMBER ME & FORGOT PASS
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Checkbox(
                              value: _isRememberMe,
                              activeColor: PrigelTheme.primaryBlue,
                              onChanged: (val) =>
                                  setState(() => _isRememberMe = val!),
                            ),
                            const Text(
                              "Ingat Saya",
                              style: TextStyle(fontSize: 13),
                            ),
                          ],
                        ),
                        TextButton(
                          onPressed: () {},
                          child: const Text(
                            "Lupa Kata Sandi?",
                            style: TextStyle(
                              color: PrigelTheme.accentOrange,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // TOMBOL LOGIN UTAMA
                    ElevatedButton(
                      onPressed: _handleLogin,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: PrigelTheme.primaryBlue,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 3,
                      ),
                      child: const Text(
                        "MASUK",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // DIVIDER: OR
                    const Row(
                      children: [
                        Expanded(child: Divider()),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 10),
                          child: Text(
                            "Atau masuk dengan",
                            style: TextStyle(color: Colors.grey, fontSize: 12),
                          ),
                        ),
                        Expanded(child: Divider()),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // SOCIAL LOGIN BUTTONS
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildSocialBtn(
                          Icons.g_mobiledata,
                          "Google",
                        ), // Bisa ganti Image.asset jika ada icon google png
                        const SizedBox(width: 16),
                        _buildSocialBtn(Icons.facebook, "Facebook"),
                      ],
                    ),

                    const Spacer(),

                    // TOMBOL GUEST MODE (OPSIONAL TAPI PENTING)
                    Center(
                      child: TextButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  const MainLayout(userRole: 'Guest'),
                            ),
                          );
                        },
                        child: const Text(
                          "Masuk Tanpa Login (Tamu)",
                          style: TextStyle(color: Colors.grey),
                        ),
                      ),
                    ),

                    // REGISTER LINK
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text("Belum punya akun? "),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const RegisterScreen(),
                              ),
                            );
                          },
                          child: const Text(
                            "Daftar Sekarang",
                            style: TextStyle(
                              color: PrigelTheme.accentOrange,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // WIDGET TOMBOL SOSMED
  Widget _buildSocialBtn(IconData icon, String label) {
    return Container(
      width: 140,
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.blue[800], size: 28),
          const SizedBox(width: 8),
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  // LOGIKA LOGIN SEDERHANA
  void _handleLogin() {
    // ... validasi kosong ...

    String emailInput = _emailController.text.toLowerCase();

    // 1. CEK LOGIN ADMIN
    if (emailInput.contains('admin')) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const AdminHomeScreen(),
        ), // Masuk ke dashboard admin
      );
      return;
    }

    // 2. CEK LOGIN MITRA / GUEST (Kode Lama)
    String role = 'Guest';
    if (emailInput.contains("mitra") || emailInput.contains("1902")) {
      role = 'Mitra';
    } else if (emailInput.contains("calon")) {
      role = 'CalonMitra'; // Tambahkan role ini untuk tes fitur daftar tadi
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => MainLayout(userRole: role)),
    );
  }
}
