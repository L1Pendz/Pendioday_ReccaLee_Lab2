import 'package:flutter/material.dart';
import 'product.dart';

class CategoryProductsScreen extends StatelessWidget {
  final String category;

  const CategoryProductsScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {

    // Todo 1: build a filtered list containing only products (if i want to see only electronics
    // then i will only see producst from electronics

    final List<Product> filteredProducts = [];

    return Scaffold(
      appBar: AppBar(title: Text(category)),
      body: ListView.builder(
        itemCount: filteredProducts.length,
        itemBuilder: (context, index) {
          final product = filteredProducts[index];
          return ListTile(
            leading: Icon(product.icon),
            title: Text(product.name),
            trailing: Text('₱${product.price.toStringAsFixed(2)}'),
            onTap: () {
              // Todo 2: call Navigator.push here, same pattern as Step 4,
            },
          );
        },
      ),
    );
  }
}
