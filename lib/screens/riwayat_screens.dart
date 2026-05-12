import 'package:flutter/material.dart';

class RiwayatScreen extends StatelessWidget {
  const RiwayatScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final List<Map<String, dynamic>> riwayat = [
      {
        "nama": "Plastik",
        "berat": "3 Kg",
        "tanggal": "10 Mei 2026"
      },
      {
        "nama": "Kertas",
        "berat": "5 Kg",
        "tanggal": "8 Mei 2026"
      },
      {
        "nama": "Logam",
        "berat": "1 Kg",
        "tanggal": "5 Mei 2026"
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Riwayat Setoran"),
        backgroundColor: Colors.green,
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: riwayat.length,
        itemBuilder: (context, index) {

          final item = riwayat[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),

            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Colors.green,
                child: Icon(
                  Icons.recycling,
                  color: Colors.white,
                ),
              ),

              title: Text(
                item["nama"],
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),

              subtitle: Text(
                "Berat: ${item["berat"]}\nTanggal: ${item["tanggal"]}",
              ),
            ),
          );
        },
      ),
    );
  }
}