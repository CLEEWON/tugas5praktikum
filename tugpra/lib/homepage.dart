import 'package:flutter/material.dart';
import 'package:tugpra/gridview.dart';
import 'package:tugpra/listview.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text('Katalog Buku'),
          backgroundColor: Colors.blueAccent,
          centerTitle: true,
          bottom: TabBar(
            tabs: [
              Tab(
                icon: Icon(Icons.list),
                text: 'ListView',
              ),
              Tab(
                icon: Icon(Icons.grid_on),
                text: 'GridView',
              ),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            buildListView(),
            buildGridView(),
          ],
        ),
      ),
    );
  }
}
