import 'package:flutter/material.dart';

class Pertemuan5 extends StatelessWidget {
  const Pertemuan5({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> items = ['Apple', 'Banana', 'Cherry'];

    return Scaffold(
      appBar: AppBar(
        title: const Text('ListView Flutter'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.local_florist, color: Colors.green),
            title: Text(items[index]),
          );
        },
      ),
    );
  }
}