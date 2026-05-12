import 'package:flutter/material.dart';
import 'sampah_screens.dart';
import 'riwayat_screens.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> menu = [
      {
        "icon": Icons.recycling,
        "title": "Setor\nSampah",
        "color": Colors.green,
      },
      {"icon": Icons.history, "title": "Riwayat", "color": Colors.blue},
      {"icon": Icons.card_giftcard, "title": "Poin", "color": Colors.purple},
      {"icon": Icons.location_on, "title": "Lokasi", "color": Colors.orange},
    ];

    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(30),
                    bottomRight: Radius.circular(30),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 10),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text(
                          "Bank Sampah Pintar",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Icon(Icons.notifications, color: Colors.white),
                      ],
                    ),

                    const SizedBox(height: 25),

                    Row(
                      children: [
                        const CircleAvatar(
                          radius: 30,
                          backgroundColor: Colors.white,
                          child: Icon(Icons.eco, color: Colors.green, size: 35),
                        ),

                        const SizedBox(width: 15),

                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              "Hy Riii 🌿",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            SizedBox(height: 5),

                            Text(
                              "Ayo kelola sampahmu",
                              style: TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                      ],
                    ),

                    const SizedBox(height: 25),
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text(
                                "Saldo Tabungan",
                                style: TextStyle(color: Colors.grey),
                              ),

                              SizedBox(height: 10),

                              Text(
                                "Rp 10.000",
                                style: TextStyle(
                                  color: Colors.green,
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),

                          Container(
                            padding: const EdgeInsets.all(15),
                            decoration: BoxDecoration(
                              color: Colors.green.shade100,
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: const Icon(
                              Icons.account_balance_wallet,
                              color: Colors.green,
                              size: 40,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Menu",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 20),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: menu.map((item) {
                        return GestureDetector(
                          onTap: () {
                            if (item["title"] == "Setor\nSampah") {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const SampahScreen(),
                                ),
                              );
                            }
                            // RIWAYAT
                            else if (item["title"] == "Riwayat") {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const RiwayatScreen(),
                                ),
                              );
                            }
                          },

                          child: Column(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(18),
                                decoration: BoxDecoration(
                                  color: item["color"].withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                      
                                child: Icon(
                                  item["icon"],
                                  color: item["color"],
                                  size: 35,
                                ),
                              ),

                              const SizedBox(height: 10),
                              Text(item["title"], textAlign: TextAlign.center),
                            ],
                          ),
                        );
                      }).toList(),
                    ),

                    const SizedBox(height: 40),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          padding: const EdgeInsets.symmetric(vertical: 18),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SampahScreen(),
                            ),
                          );
                        },
                        child: const Text(
                          "Lihat Daftar Sampah",
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
