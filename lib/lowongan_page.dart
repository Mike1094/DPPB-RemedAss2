import 'package:flutter/material.dart';
import 'data_dummy.dart';

class LowonganPage extends StatelessWidget {
  const LowonganPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Lowongan Pekerjaan'),
      ),
      body: ListView.builder(
        itemCount: lowonganList.length,
        itemBuilder: (context, index) {
          final lowongan = lowonganList[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    lowongan['posisi']!,
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      const Icon(Icons.business, size: 16),
                      const SizedBox(width: 5),
                      Text(lowongan['perusahaan']!),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Lokasi: ${lowongan['lokasi']}"),
                      Chip(label: Text(lowongan['tipe']!)),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}