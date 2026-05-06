import 'package:flutter/material.dart';

class Pertemuan4 extends StatelessWidget {
  const Pertemuan4({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pertemuan 4'),
        backgroundColor: Colors.blueAccent,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 10),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.grey),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text("AlertDialog"),
                    contentPadding: const EdgeInsets.all(20),
                    content: const Text("Ini AlertDialog"),
                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        child: const Text("Tutup"),
                      )
                    ],
                  ),
                );
              },
              child: const Text("Show Dialog", style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}