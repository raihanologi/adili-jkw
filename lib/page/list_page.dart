import 'package:flutter/material.dart';
import 'materi/pertemuan1.dart';
import 'materi/pertemuan2.dart';
import 'materi/pertemuan3.dart';
import 'materi/pertemuan4.dart';
import 'materi/pertemuan5.dart';
import 'materi/pertemuan6.dart';
import 'materi/pertemuan7.dart';

class ListPage extends StatefulWidget {
  const ListPage({super.key});

  @override
  State<ListPage> createState() => _ListPageState();
}

class _ListPageState extends State<ListPage> {
  // Data list pertemuan
  final List<Map<String, dynamic>> pertemuanList = [
    {'title': 'Pertemuan 1', 'subtitle': 'Pengenalan Android', 'page': const Pertemuan1()},
    {'title': 'Pertemuan 2', 'subtitle': 'Widget & Button', 'page': const Pertemuan2()},
    {'title': 'Pertemuan 3', 'subtitle': 'Activity & Intent', 'page': const Pertemuan3()},
    {'title': 'Pertemuan 4', 'subtitle': 'Toast & AlertDialog', 'page': const Pertemuan4()},
    {'title': 'Pertemuan 5', 'subtitle': 'ListView', 'page': const Pertemuan5()},
    {'title': 'Pertemuan 6', 'subtitle': 'Checkbox', 'page': const Pertemuan6()},
    {'title': 'Pertemuan 7', 'subtitle': 'Radio Button', 'page': const Pertemuan7()},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("by raihanologi"),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: pertemuanList.length,
        itemBuilder: (context, index) {
          final item = pertemuanList[index];
          return Card(
            child: ListTile(
              leading: const Icon(Icons.list),
              title: Text(item['title']),
              subtitle: Text(item['subtitle']),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => item['page']),
                );
              },
            ),
          );
        },
      ),
    );
  }
}