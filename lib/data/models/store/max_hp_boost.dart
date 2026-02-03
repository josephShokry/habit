import 'package:flutter/material.dart';
import 'package:flutter_riverpod/src/consumer.dart';
import 'package:habit/data/models/store/store_item.dart';
import 'package:habit/data/riverdrop/providers/user_info_provider.dart';

class MaxHpBoost extends StoreItem {
  final int hpIncrease;

  const MaxHpBoost({
    required super.name,
    required super.price,
    required this.hpIncrease,
  }):
    super(
      description: 'Permanently increase max HP by $hpIncrease',
      icon: Icons.fitness_center,
      color: const Color(0xFF8E44AD),
      type: 'power',
    );
  
  @override
  void applyEffect(WidgetRef ref) {
    // ref.read(userInfoProvider.notifier).increaseMaxHealthBy(hpIncrease);
  }
}