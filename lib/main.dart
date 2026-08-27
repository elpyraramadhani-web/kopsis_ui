import 'package:flutter/material.dart';

void main() => runApp(MyApp());

final int stok = 0;
final String kategori= 'Minuman'; 

IconData getIconByKategori(String kategori){
  switch (kategori){
    case 'ATK':
      return Icons.inventory_2;
    case 'Makanan':
      return Icons.fastfood;
    case 'Minuman':
      return Icons.local_drink;
    default:
      return Icons.category;
  }
}


class MyApp extends StatelessWidget {
  MyApp({super.key});

  //List Data Barang
  final List<Map<String, dynamic>> daftarBarang = [
    {'nama': 'Buku Tulis', 'Anggota':3000, 'Umum': 3500, 'Stok': 40},
    {'nama': 'Pulpen', 'Anggota':2500, 'Umum': 3000, 'Stok': 25},
    {'nama': 'Roti', 'Anggota':5000, 'Umum': 5500, 'Stok': 15},
    //Menambahkan 5 barang lagi
    {'nama': 'Pengapus', 'Anggota': 1500, 'Umum': 2000, 'Stok': 20},
    {'nama': 'Penggaris', 'Anggota':3000, 'Umum': 3500, 'Stok': 10},
    {'nama': 'Gunting', 'Anggota':9000, 'Umum': 10000, 'Stok': 15},
    {'nama': 'Kalkulator', 'Anggota':19000, 'Umum': 20000, 'Stok': 5},
    {'nama': 'Air Mineral', 'Anggota':3000, 'Umum': 3500, 'Stok': 30},
    {'nama': 'Pembatas Buku', 'Anggota':3000, 'Umum': 3500, 'Stok': 20},
    {'nama': 'Kotak Pensil', 'Anggota':3000, 'Umum': 3500, 'Stok': 30}
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Koperasi Sekolah')),
        body: ListView.builder(
          itemCount: daftarBarang.length,
          itemBuilder: (context, index) {
            final barang = daftarBarang[index];
            return Card(
              margin: const EdgeInsets.all(8),
              child: ListTile(
                leading: const Icon(Icons.inventory_2),
                title: Text(barang['nama']),
                subtitle: Text('Anggota Rp' + barang['Anggota'].toString()),
                trailing: Text('Stok' + barang['Stok'].toString()),
              ),
            );
          },
        ),
    )
    );
  }
}