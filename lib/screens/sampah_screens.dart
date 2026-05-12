import 'package:flutter/material.dart';
import 'form_screens.dart';

class SampahScreen extends StatelessWidget {
  const SampahScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> sampah = [
      {
        "nama": "Kertas",
        "harga": "Rp 2.000 / kg",
        "icon": Icons.description,
        "color": Colors.green,
      },
      {
        "nama": "Plastik",
        "harga": "Rp 3.500 / kg",
        "icon": Icons.local_drink,
        "color": Colors.blue,
      },
      {
        "nama": "Logam",
        "harga": "Rp 8.000 / kg",
        "icon": Icons.hardware,
        "color": Colors.orange,
      },
      {
        "nama": "Kaca",
        "harga": "Rp 1.500 / kg",
        "icon": Icons.wine_bar,
        "color": Colors.teal,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Daftar Sampah"),
        backgroundColor: Colors.green,
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: sampah.length,
        itemBuilder: (context, index) {
          final item = sampah[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),

            child: ListTile(
              contentPadding: const EdgeInsets.all(15),

              leading: CircleAvatar(
                backgroundColor: item["color"].withOpacity(0.2),
                child: Icon(item["icon"], color: item["color"]),
              ),

              title: Text(
                item["nama"],
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),

              subtitle: Text(item["harga"]),

              trailing: const Icon(Icons.arrow_forward_ios),

              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        FormScreen(nama: item["nama"], harga: item["harga"]),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
