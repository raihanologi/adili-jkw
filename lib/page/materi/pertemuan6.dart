import 'package:flutter/material.dart';

class Pertemuan6 extends StatefulWidget {
  const Pertemuan6({super.key});

  @override
  State<Pertemuan6> createState() => _Pertemuan6State();
}

class _Pertemuan6State extends State<Pertemuan6> {
  bool minuman = false;
  bool makanan = false;
  List<String> menu = [];

  void updateMenu() {
    menu.clear();
    if (minuman == true) {
      menu.addAll(['Teh Manis', 'Kopi', 'Air Mineral']);
    }
    if (makanan == true) {
      menu.addAll(['Nasi Goreng', 'Kwetiau Goreng', 'Mie Tek-Tek']);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pertemuan 6"),
        backgroundColor: Colors.blueAccent,
      ),
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 20),
            const Text(
              'Menu Restoku',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 20),
            Card(
              child: SizedBox(
                height: 70,
                width: 250,
                child: Row(
                  children: [
                    Checkbox(
                      value: minuman,
                      onChanged: (value) {
                        setState(() {
                          minuman = !minuman;
                          updateMenu();
                        });
                      },
                      activeColor: Colors.lightBlueAccent,
                      checkColor: Colors.black,
                    ),
                    const SizedBox(width: 10),
                    const Icon(Icons.local_drink), // Pengganti image.asset minuman
                    const SizedBox(width: 15),
                    const Text('Minuman', style: TextStyle(fontSize: 18)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Card(
              child: SizedBox(
                height: 70,
                width: 250,
                child: Row(
                  children: [
                    Checkbox(
                      value: makanan,
                      onChanged: (value) {
                        setState(() {
                          makanan = !makanan;
                          updateMenu();
                        });
                      },
                      activeColor: Colors.lightBlueAccent,
                      checkColor: Colors.black,
                    ),
                    const SizedBox(width: 10),
                    const Icon(Icons.fastfood), // Pengganti image.asset makanan
                    const SizedBox(width: 15),
                    const Text('Makanan', style: TextStyle(fontSize: 18)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Menu :',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 15),
            Wrap(children: [for (var item in menu) Text('$item, ')]),
          ],
        ),
      ),
    );
  }
}