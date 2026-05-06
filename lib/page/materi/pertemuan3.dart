import 'package:flutter/material.dart';

class Pertemuan3 extends StatelessWidget {
  const Pertemuan3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pertemuan 3 - Activity & Intent'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Container(
        color: Colors.red,
        child: const Center(
          child: Text(
            'Halaman Pertemuan 3',
            style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}