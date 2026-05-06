import 'package:flutter/material.dart';

class Pertemuan1 extends StatelessWidget {
  const Pertemuan1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Aplikasi Pertamaku'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: Text('Hello World'),
      ),
    );
  }
}