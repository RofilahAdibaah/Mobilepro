import 'package:flutter/material.dart';
import '../model/poli.dart';
import 'poli_detail.dart';

class PoliItem extends StatelessWidget {
  final Poli poli;
  final Color backgroundColor;

  const PoliItem({
    Key? key,
    required this.poli,
    this.backgroundColor = Colors.white, // default putih
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => PoliDetail(poli: poli)),
        );
      },
      child: Card(
        color: backgroundColor,
        margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
        child: ListTile(
          contentPadding:
              const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
          title: Text(poli.namaPoli),
        ),
      ),
    );
  }
}
