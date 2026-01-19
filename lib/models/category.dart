import 'package:flutter/material.dart';

class Category {
  Category({required this.id,this.color = Colors.teal, required this.title});
  final String id;
  final String title;
  final Color color;
}
