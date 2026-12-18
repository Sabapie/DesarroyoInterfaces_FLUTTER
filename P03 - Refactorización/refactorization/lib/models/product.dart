import 'package:flutter/material.dart';

class Product {
  Product({
    required this.id,
    required this.name,
     this.description,
    required this.category,
    required this.price,
    required this.icon,
    required this.color,
  });

  Product.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? "";
    name = json['name'] ?? "";
    description = json['description'] ?? "";
    category = json['category'] ?? "";
    price = json['price'] ?? "";
    icon = json['icon'] ?? "";
    color = json['color'] ?? "";
  }

  late int id;
  late String name;
  String? description;
  late String category;
  late double price;
  late IconData icon;
  late Color color;
}
