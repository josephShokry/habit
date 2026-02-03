// Store Item Model
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

abstract class StoreItem {
  final String name;
  final String description;
  final int price;
  final IconData icon;
  final Color color;
  final String type;

  const StoreItem({
    required this.name,
    required this.description,
    required this.price,
    required this.icon,
    required this.color,
    required this.type,
  });

  void applyEffect(WidgetRef ref);
}