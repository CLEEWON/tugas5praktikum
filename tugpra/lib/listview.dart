import 'package:flutter/material.dart';
import 'package:tugpra/buku.dart';
import 'package:tugpra/detailpage.dart';

Widget buildListView() {
  Buku data = Buku();

  return ListView.builder(
    itemCount: data.dataBuku.length,
    itemBuilder: (context, index) {
      final item = data.dataBuku[index];

      return Card(
        margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        child: ListTile(
          leading: Image.network(
            item['gambar'] ?? '',
            width: 70,
            fit: BoxFit.cover,
          ),
          title: Text(item['judul'] ?? ''),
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
        ),
      );
    },
  );
}
