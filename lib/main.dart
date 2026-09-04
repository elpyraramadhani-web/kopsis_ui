import 'package:flutter/material.dart';
import 'barang_card.dart';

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


class MyApp extends StatefulWidget {
  MyApp({super.key});

  //List Data Barang
  final List<Map<String, dynamic>> daftarBarang = [
    {'nama': 'Buku Tulis Bergaris 58 Lembar Sampul Tebal', 'Anggota': 3000, 'Umum': 3500, 'Stok': 40, 'Kategori': 'ATK'},
    {'nama': 'Pulpen', 'Anggota': 2500, 'Umum': 3000, 'Stok': 25, 'Kategori': 'ATK'},
    {'nama': 'Roti', 'Anggota': 5000, 'Umum': 5500, 'Stok': 15, 'Kategori': 'Makanan'},
    {'nama': 'Pengapus', 'Anggota': 1500, 'Umum': 2000, 'Stok': 20, 'Kategori': 'ATK'},
    {'nama': 'Penggaris', 'Anggota': 3000, 'Umum': 3500, 'Stok': 10, 'Kategori': 'ATK'},
    {'nama': 'Gunting', 'Anggota': 9000, 'Umum': 10000, 'Stok': 15, 'Kategori': 'ATK'},
    {'nama': 'Kalkulator', 'Anggota': 19000, 'Umum': 20000, 'Stok': 5, 'Kategori': 'ATK'},
    {'nama': 'Air Mineral', 'Anggota': 3000, 'Umum': 3500, 'Stok': 30, 'Kategori': 'Minuman'},
    {'nama': 'Pembatas Buku', 'Anggota': 3000, 'Umum': 3500, 'Stok': 20, 'Kategori': 'ATK'},
    {'nama': 'Kotak Pensil', 'Anggota': 3000, 'Umum': 3500, 'Stok': 1, 'Kategori': 'ATK'},
  ];

  @override
  State<MyApp> createState() => _MyAppState();
}

  class _MyAppState extends State<MyApp> {
    late TextEditingController _controller;
    String kataCari = '';

    @override
    void initState() {
      super.initState();
      _controller = TextEditingController();
    }

    @override
    void dispose() {
      _controller.dispose();
      super.dispose();
    }

  @override
  Widget build(BuildContext context) {   
  //Ngecek barang yang stoknya masih ada
  final barangTersedia =
      widget.daftarBarang.where((barang) => barang['Stok'] > 0).toList();

  final hasilCari = barangTersedia
  .where((b) => b['nama'].toLowerCase().contains(kataCari))
  .toList();
      
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Koperasi Sekolah')),
        body: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: 'Cari Barang...',
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (nilai) {
                setState(() {
                  kataCari = nilai.toLowerCase();
                });
              },
            ),
            Text('Lebar layar: ' + MediaQuery.of(context).size.width.toString()),
            Expanded(
              child: LayoutBuilder(
                builder: (context,  constraints) {
                  int kolom;
                  if (constraints.maxWidth < 600) {
                    kolom = 1;
                  } else if (constraints.maxWidth < 900) {
                    kolom = 2;
                  } else {
                    kolom = 3;
                  }

                  return GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: kolom,
                      childAspectRatio: 3,
                    ),
                    itemCount: hasilCari.length,
                    itemBuilder: (context, index) {
                      final barang = hasilCari[index];
                      return BarangCard(
                        nama: barang['nama'],
                        hargaAnggota: barang['Anggota'],
                        stok: barang['Stok'],
                        kategori: barang['Kategori'],
                        sorot: barang['Stok'] < 5,
                      );
                    },
                  );
                } 
              ),
            ),
          ]

        )
    )
    );
  }
}
