import 'package:flutter/material.dart';
import 'data_dummy.dart';

class LamaranPage extends StatelessWidget {
  const LamaranPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Riwayat Lamaran'),
      ),
      body: ListView.builder(
        itemCount: lamaranList.length,
        itemBuilder: (context, index) {
          final lamaran = lamaranList[index];
          return ListTile(
            leading: const CircleAvatar(child: Icon(Icons.assignment)),
            title: Text(lamaran['posisi']!), // [cite: 62]
            subtitle: Text("${lamaran['perusahaan']}\nTanggal: ${lamaran['tanggal']}"),
            isThreeLine: true,
            trailing: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: lamaran['status'] == 'Diterima' ? Colors.green[100] : Colors.orange[100],
                borderRadius: BorderRadius.circular(5),
              ),
              child: Text(
                lamaran['status']!,
                style: TextStyle(
                  color: lamaran['status'] == 'Diterima' ? Colors.green[900] : Colors.orange[900],
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}