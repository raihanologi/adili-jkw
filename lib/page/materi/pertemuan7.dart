import 'package:flutter/material.dart';

class Pertemuan7 extends StatefulWidget {
  const Pertemuan7({super.key});

  @override
  State<Pertemuan7> createState() => _Pertemuan7State();
}

class _Pertemuan7State extends State<Pertemuan7> {
  String? _selectedGender; // Variabel untuk menyimpan nilai yang dipilih

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contoh Radio Button'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const Text(
              'Pilih Jenis Kelamin:',
              style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold),
            ),
            ListTile(
              title: const Text('Pria'),
              leading: Radio<String>(
                value: 'pria',
                groupValue: _selectedGender,
                onChanged: (String? value) {
                  setState(() {
                    _selectedGender = value;
                  });
                },
              ),
            ),
            ListTile(
              title: const Text('Wanita'),
              leading: Radio<String>(
                value: 'wanita',
                groupValue: _selectedGender,
                onChanged: (String? value) {
                  setState(() {
                    _selectedGender = value;
                  });
                },
              ),
            ),
            ListTile(
              title: const Text('Lainnya'),
              leading: Radio<String>(
                value: 'lainnya',
                groupValue: _selectedGender,
                onChanged: (String? value) {
                  setState(() {
                    _selectedGender = value;
                  });
                },
              ),
            ),
            const SizedBox(height: 20.0),
            Text(
              'Jenis Kelamin yang Dipilih: ${_selectedGender ?? 'Belum dipilih'}',
              style: const TextStyle(fontSize: 16.0),
            ),
          ],
        ),
      ),
    );
  }
}