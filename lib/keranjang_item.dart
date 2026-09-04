import 'package:flutter/material.dart';

class KeranjangItem extends StatefulWidget{
  final int stok;
  final int harga;

  const KeranjangItem({super.key, required this.stok, required this.harga});

  @override
  State<KeranjangItem> createState() => _KeranjangItemState();
}

class _KeranjangItemState extends State<KeranjangItem> {
  int jumlah = 1;

  @override
  void initState() {
    super.initState();
    print('initState dipanggil'); 
  }

  @override
  Widget build (BuildContext context) {
    print('build dipanggil');
    return Row (
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          icon: const Icon(Icons.remove),
          onPressed: () {
            setState(() {
              if (jumlah > 0) jumlah --;
            });
          },
        ),
        Text(jumlah.toString()),
        IconButton(
          icon : const Icon(Icons.add),
          onPressed: () {
            if(jumlah < widget.stok) {
            setState(() {
             jumlah ++;
            });
            }else{
              // Tampilan Pesan jika nilai stok mencapai batas stok
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Jumlah tidak boleh melibihi stok barang!')   )
              );
            }
          },
        ),
        const SizedBox(width: 8),
        Text('Rp${jumlah * widget.harga}',
        style: const TextStyle(
          fontSize: 12,
          color: Colors.green, 
          fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  @override
  void dispose() {
    print('dispose dipanggil');
    super.dispose();
  }
}




