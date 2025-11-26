import 'package:flutter/material.dart';
import '../data/laptops.dart';
import '../widgets/laptop_list_item.dart';

class LaptopListPage extends StatelessWidget {
  const LaptopListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Katalog Laptop'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: laptopsList.length,
        itemBuilder: (context, index) {
          return LaptopListItem(product: laptopsList[index]);
        },
      ),
    );
  }
}
