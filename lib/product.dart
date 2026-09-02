import 'package:flutter/material.dart';

class Product {
  final String name;
  final String category;
  final double price;
  final IconData icon;

  const Product({
    required this.name,
    required this.category,
    required this.price,
    required this.icon,
  });
}

const List<Product> allProducts = [
  Product(
    name: 'Wireless Headphones',
    category: 'Electronics',
    price: 99.99,
    icon: Icons.headphones,
  ),
  Product(
    name: 'Running Shoes',
    category: 'Apparel',
    price: 79.99,
    icon: Icons.directions_run,
  ),
  Product(
    name: 'Coffee Maker',
    category: 'Home Appliances',
    price: 49.99,
    icon: Icons.coffee_maker,
  ),
  Product(
    name: 'Smart Watch',
    category: 'Electronics',
    price: 199.99,
    icon: Icons.watch,
  ),
  Product(
    name: 'Leather Backpack',
    category: 'Accessories',
    price: 120.00,
    icon: Icons.backpack,
  ),
  Product(
    name: 'Water Bottle',
    category: 'Fitness',
    price: 24.99,
    icon: Icons.water_drop,
  ),
];