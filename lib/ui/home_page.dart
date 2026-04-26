import 'package:flutter/material.dart';
import '../model/transaksi.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Transaksi> transaksiList = [];

  @override
  void initState() {
    super.initState();
    loadData();
  }

  void loadData() {
    transaksiList = [
      Transaksi(namaLayanan: "Kunci Motor", harga: 15000, waktu: "08:00"),
      Transaksi(namaLayanan: "Kunci Mobil", harga: 50000, waktu: "09:00"),
    ];
  }

  int get totalHariIni {
    return transaksiList.fold(0, (sum, item) => sum + item.harga);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Aneka Kunci")),
      body: Column(
        children: [
          const SizedBox(height: 20),

          // 💰 TOTAL
          Text(
            "Rp $totalHariIni",
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 20),

          // 📋 LIST
          Expanded(
            child: ListView.builder(
              itemCount: transaksiList.length,
              itemBuilder: (context, index) {
                final t = transaksiList[index];

                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: ListTile(
                    title: Text(t.namaLayanan),
                    subtitle: Text(t.waktu),
                    trailing: Text("Rp ${t.harga}"),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
