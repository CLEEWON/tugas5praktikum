import 'package:flutter/material.dart';
import 'package:tugpra/buku.dart';
import 'package:tugpra/detailpage.dart';

Widget buildGridView() {
  Buku data = Buku();

  return GridView.builder(
    itemCount: data.dataBuku.length,
    padding: EdgeInsets.all(10),
    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      crossAxisSpacing: 10,
      mainAxisSpacing: 15,
    ),
    itemBuilder: (context, index) {
      final item = data.dataBuku[index];

      return GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailPage(
                judul: item['judul']!,
                gambar: item['gambar']!,
                deskripsi: item['deskripsi']!,
              ),
            ),
          );
        },
        child: Card(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: Image.network(
                  item['gambar']!,
                  fit: BoxFit.cover,
                ),
              ),
              Text(
                item['judul']!,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    },
  );
}
