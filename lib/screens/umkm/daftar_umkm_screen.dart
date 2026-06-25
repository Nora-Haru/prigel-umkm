import 'package:flutter/material.dart';
import '../../config/theme.dart';
import '../account/account_screen.dart'; // Untuk navigasi balik simulasi

class DaftarUmkmScreen extends StatefulWidget {
  const DaftarUmkmScreen({super.key});

  @override
  State<DaftarUmkmScreen> createState() => _DaftarUmkmScreenState();
}

class _DaftarUmkmScreenState extends State<DaftarUmkmScreen> {
  int _currentStep = 0;

  // Controller Form (Simulasi)
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Pendaftaran Mitra Binaan",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      backgroundColor: Colors.white,
      body: Form(
        key: _formKey,
        child: Stepper(
          type: StepperType.vertical,
          currentStep: _currentStep,
          onStepContinue: () {
            if (_currentStep < 3) {
              setState(() => _currentStep += 1);
            } else {
              _submitRegistration();
            }
          },
          onStepCancel: () {
            if (_currentStep > 0) {
              setState(() => _currentStep -= 1);
            }
          },
          controlsBuilder: (context, details) {
            return Padding(
              padding: const EdgeInsets.only(top: 20),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: details.onStepContinue,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: PrigelTheme.primaryBlue,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      child: Text(
                        _currentStep == 3 ? "AJUKAN SEKARANG" : "LANJUT",
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  if (_currentStep > 0)
                    TextButton(
                      onPressed: details.onStepCancel,
                      child: const Text(
                        "KEMBALI",
                        style: TextStyle(color: Colors.grey),
                      ),
                    ),
                ],
              ),
            );
          },
          steps: [
            // STEP 1: IDENTITAS PEMILIK
            Step(
              title: const Text("Identitas Pemilik"),
              subtitle: const Text("Sesuai KTP"),
              isActive: _currentStep >= 0,
              state: _currentStep > 0 ? StepState.complete : StepState.editing,
              content: Column(
                children: [
                  _buildTextField("Nama Lengkap (Sesuai KTP)", Icons.person),
                  const SizedBox(height: 15),
                  _buildTextField(
                    "NIK (Nomor Induk Kependudukan)",
                    Icons.credit_card,
                    isNumber: true,
                  ),
                  const SizedBox(height: 15),
                  _buildTextField(
                    "Nomor WhatsApp Aktif",
                    Icons.phone,
                    isNumber: true,
                  ),
                  const SizedBox(height: 15),
                  _buildTextField("Email", Icons.email),
                ],
              ),
            ),

            // STEP 2: PROFIL USAHA
            Step(
              title: const Text("Profil Usaha"),
              subtitle: const Text("Detail bisnis Anda"),
              isActive: _currentStep >= 1,
              state: _currentStep > 1 ? StepState.complete : StepState.editing,
              content: Column(
                children: [
                  _buildTextField("Nama Usaha / Brand", Icons.store),
                  const SizedBox(height: 15),
                  DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                      labelText: "Kategori Usaha",
                      prefixIcon: const Icon(
                        Icons.category,
                        color: Colors.grey,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    items:
                        [
                              "Kuliner",
                              "Fashion",
                              "Kriya",
                              "Agro",
                              "Jasa",
                              "Lainnya",
                            ]
                            .map(
                              (e) => DropdownMenuItem(value: e, child: Text(e)),
                            )
                            .toList(),
                    onChanged: (val) {},
                  ),
                  const SizedBox(height: 15),
                  _buildTextField(
                    "Lama Usaha Berjalan (Tahun)",
                    Icons.history,
                    isNumber: true,
                  ),
                  const SizedBox(height: 15),
                  _buildTextField(
                    "Estimasi Omzet Bulanan",
                    Icons.monetization_on,
                    isNumber: true,
                  ),
                ],
              ),
            ),

            // STEP 3: LOKASI & ALAMAT
            Step(
              title: const Text("Lokasi Produksi"),
              subtitle: const Text("Untuk keperluan survey"),
              isActive: _currentStep >= 2,
              state: _currentStep > 2 ? StepState.complete : StepState.editing,
              content: Column(
                children: [
                  _buildTextField(
                    "Alamat Lengkap",
                    Icons.location_on,
                    maxLines: 3,
                  ),
                  const SizedBox(height: 15),
                  DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                      labelText: "Kecamatan",
                      prefixIcon: const Icon(Icons.map, color: Colors.grey),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    items:
                        [
                              "Pacitan",
                              "Kebonagung",
                              "Arjosari",
                              "Tulakan",
                              "Ngadirojo",
                              "Punung",
                              "Pringkuku",
                              "Donorojo",
                              "Tegalombo",
                              "Nawangan",
                              "Bandar",
                              "Sudimoro",
                            ]
                            .map(
                              (e) => DropdownMenuItem(value: e, child: Text(e)),
                            )
                            .toList(),
                    onChanged: (val) {},
                  ),
                  const SizedBox(height: 15),
                  OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.my_location),
                    label: const Text("Ambil Titik Koordinat GPS"),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 45),
                    ),
                  ),
                ],
              ),
            ),

            // STEP 4: BERKAS LEGALITAS
            Step(
              title: const Text("Unggah Berkas"),
              subtitle: const Text("Foto KTP & Produk"),
              isActive: _currentStep >= 3,
              state: _currentStep == 3 ? StepState.editing : StepState.indexed,
              content: Column(
                children: [
                  _buildUploadBox("Foto KTP Pemilik"),
                  const SizedBox(height: 15),
                  _buildUploadBox("Foto Produk Utama"),
                  const SizedBox(height: 15),
                  _buildUploadBox("Foto Tempat Produksi"),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.blue[50],
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: Colors.blue.withValues(alpha: 0.3),
                      ),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.info_outline, color: Colors.blue),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            "Data Anda akan diverifikasi oleh tim PLUT dalam 3x24 jam kerja.",
                            style: TextStyle(fontSize: 12),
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
  }

  void _submitRegistration() {
    // Tampilkan Dialog Sukses
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        title: const Icon(Icons.check_circle, color: Colors.green, size: 60),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Pengajuan Berhasil!",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            SizedBox(height: 10),
            Text(
              "Terima kasih telah mendaftar. Status akun Anda sekarang berubah menjadi 'Calon Mitra'. Silakan cek menu Akun secara berkala.",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx); // Tutup Dialog
              Navigator.pop(context); // Tutup Screen Daftar

              // SIMULASI PERUBAHAN STATE:
              // Di aplikasi nyata, ini update ke backend/provider
              // Kita navigasi paksa ke AccountScreen dengan role 'CalonMitra' untuk demo
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (_) => const AccountScreen(role: 'CalonMitra'),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: PrigelTheme.primaryBlue,
              foregroundColor: Colors.white,
            ),
            child: const Text("Ke Menu Akun"),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField(
    String label,
    IconData icon, {
    bool isNumber = false,
    int maxLines = 1,
  }) {
    return TextFormField(
      keyboardType: isNumber ? TextInputType.number : TextInputType.text,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.grey),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
      ),
    );
  }

  Widget _buildUploadBox(String label) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey, style: BorderStyle.solid),
        borderRadius: BorderRadius.circular(12),
        color: Colors.grey[50],
      ),
      child: Column(
        children: [
          const Icon(Icons.cloud_upload_outlined, size: 40, color: Colors.grey),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
          const Text(
            "Klik untuk unggah (Max 2MB)",
            style: TextStyle(color: Colors.grey, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
