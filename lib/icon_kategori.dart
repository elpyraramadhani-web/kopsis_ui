import 'package:flutter/material.dart';

class IkonKategori extends StatelessWidget {
  final String kategori;
  const IkonKategori({super.key, required this.kategori});

  @override
  Widget build(BuildContext context) {
    return const Icon(Icons.shopping_bag);
  }
}