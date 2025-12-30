import 'package:flutter/material.dart';
import 'theme_mode.dart'; // PENTING: Import ini agar themeNotifier dikenali

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  // State dummy untuk fitur yang belum ada backend-nya
  bool _notifLowongan = true;
  bool _notifStatus = true;

  @override
  Widget build(BuildContext context) {
    // Mengecek apakah mode gelap sedang aktif berdasarkan variabel global
    final isDarkMode = themeNotifier.value == ThemeMode.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Pengaturan"),
      ),
      body: ListView(
        children: [
          // Bagian 1: Notifikasi Lowongan (Dummy)
          SwitchListTile(
            title: const Text("Notifikasi Lowongan Baru"),
            subtitle: const Text("Dapatkan info saat ada lowongan baru"),
            secondary: const Icon(Icons.notifications_active),
            value: _notifLowongan,
            onChanged: (bool value) {
              setState(() {
                _notifLowongan = value;
              });
              // Feedback visual sederhana (Opsional)
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(value ? "Notifikasi Lowongan Diaktifkan" : "Notifikasi Lowongan Dimatikan"),
                  duration: const Duration(seconds: 1),
                ),
              );
            },
          ),
          
          const Divider(),

          // Bagian 2: Mode Gelap (Berfungsi Nyata)
          SwitchListTile(
            title: const Text("Mode Gelap"),
            subtitle: const Text("Ubah tampilan menjadi gelap"),
            secondary: Icon(isDarkMode ? Icons.dark_mode : Icons.light_mode),
            // Nilai switch mengikuti status global
            value: isDarkMode, 
            onChanged: (bool value) {
              // Saat switch ditekan, ubah nilai global
              // main.dart akan mendeteksi perubahan ini dan merender ulang aplikasi
              themeNotifier.value = value ? ThemeMode.dark : ThemeMode.light;
              
              // Kita panggil setState kosong agar UI switch di halaman ini ikut bergeser visualnya
              setState(() {}); 
            },
          ),

          const Divider(),

          // Bagian 3: Notifikasi Status Lamaran (Dummy)
          SwitchListTile(
            title: const Text("Notifikasi Status Lamaran"),
            subtitle: const Text("Info jika lamaran diterima/ditolak"),
            secondary: const Icon(Icons.assignment_turned_in),
            value: _notifStatus,
            onChanged: (bool value) {
              setState(() {
                _notifStatus = value;
              });
            },
          ),
        ],
      ),
    );
  }
}