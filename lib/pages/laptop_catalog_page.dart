import 'package:flutter/material.dart';
import '../data/laptops.dart';
import '../widgets/laptop_card.dart';

class LaptopCatalogPage extends StatelessWidget {
  const LaptopCatalogPage({super.key});

  int _getCrossAxisCount(double width) {
    if (width < 600) {
      return 2; // Mobile
    } else if (width < 1000) {
      return 3; // Tablet
    } else {
      return 4; // Desktop
    }
  }

  double _getChildAspectRatio(double width) {
    if (width < 600) {
      return 0.65; // Mobile
    } else if (width < 1000) {
      return 0.7; // Tablet
    } else {
      return 0.75; // Desktop
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Katalog Laptop'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final crossAxisCount = _getCrossAxisCount(constraints.maxWidth);
          final childAspectRatio = _getChildAspectRatio(constraints.maxWidth);

          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: childAspectRatio,
            ),
            itemCount: laptopsList.length,
            itemBuilder: (context, index) {
              return LaptopCard(product: laptopsList[index]);
            },
          );
        },
      ),
    );
  }
}
