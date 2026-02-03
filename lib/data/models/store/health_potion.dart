import 'package:flutter/material.dart';
import 'package:flutter_riverpod/src/consumer.dart';
import 'package:habit/data/models/store/store_item.dart';
import 'package:habit/data/riverdrop/providers/user_info_provider.dart';

class HealthPotion extends StoreItem {
  final int restoreAmount;

  const HealthPotion({
    required super.name,
    required super.price,
    required this.restoreAmount,
  }):
    super(
      description: 'Restore $restoreAmount HP instantly',
      icon: Icons.favorite,
      color: const Color(0xFFE74C3C),
      type: 'health',
    );

  @override
  void applyEffect(WidgetRef ref) {
    ref.read(userInfoProvider.notifier).restoreHealth(restoreAmount);
  }
}