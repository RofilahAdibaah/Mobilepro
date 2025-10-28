import 'package:flutter/material.dart';
import '../model/poli.dart';
import '../widget/sidebar.dart';
// ignore: unused_import
import 'poli_detail.dart';
import 'poli_item.dart';
import 'poli_form.dart';

class PoliPage extends StatefulWidget {
  const PoliPage({super.key});

  @override
  State<PoliPage> createState() => _PoliPageState();
}

class _PoliPageState extends State<PoliPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Sidebar(),
      appBar: AppBar(
        title: const Text("Data Poli"),
        actions: [
          GestureDetector(
            child: const Icon(Icons.add),
            onTap: () {
              Navigator.push(
                  context, MaterialPageRoute(builder: (context) => PoliForm()));
            },
          )
        ],
      ),
      body: ListView(
        children: [
          PoliItem(
            poli: Poli(namaPoli: "Poli Anak", namaDokter: "Dr. Ananda"),
            backgroundColor: const Color(0xFFFFF0F5),
          ),
          PoliItem(
            poli: Poli(namaPoli: "Poli Kandungan", namaDokter: "Dr. Husna"),
            backgroundColor: const Color(0xFFE6E6FA),
          ),
          PoliItem(
            poli: Poli(namaPoli: "Poli Gigi", namaDokter: "Dr. Lia"),
            backgroundColor: Color.fromARGB(255, 246, 247, 197),
          ),
          PoliItem(
            poli: Poli(namaPoli: "Poli THT", namaDokter: "Dr. Elista"),
            backgroundColor: const Color(0xFFE0FFFF),
          ),
        ],
      ),
    );
  }
}
