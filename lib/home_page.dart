import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("SmartJob Kabupaten Bandung"),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Selamat datang di SmartJob Mobile",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Text(
                "Aplikasi ini menghubungkan pencari kerja dengan perusahaan lokal di Kabupaten Bandung. Anda dapat melihat lowongan kerja terbaru dan memantau riwayat lamaran Anda dengan mudah.",
                textAlign: TextAlign.justify,
              ),
              const SizedBox(height: 20),
              Center(
                child: Image.asset(
                  'assets/banner.png',
                  height: 150,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(Icons.image, size: 100, color: Colors.grey);
                  },
                ),
              ),
              const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pushNamed(context, '/profile');
                    },
                    icon: const Icon(Icons.person),
                    label: const Text("Halaman Profil"),
                  ),
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pushNamed(context, '/settings');
                    },
                    icon: const Icon(Icons.settings),
                    label: const Text("Settings"),
                  ),
                ],
              ),
              
              const SizedBox(height: 20),
              // Center(
              //   child: ElevatedButton(
              //     style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent, foregroundColor: Colors.white),
              //     onPressed: () {
              //       if (Navigator.canPop(context)) {
              //          Navigator.pop(context);
              //       } else {
              //         ScaffoldMessenger.of(context).showSnackBar(
              //           const SnackBar(content: Text("Tidak ada halaman sebelumnya (Root)"))
              //         );
              //       }
              //     },
              //     child: const Text("Kembali"),
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}