import 'package:habit/data/models/store/health_potion.dart';
import 'package:habit/data/models/store/max_hp_boost.dart';
import 'package:habit/data/models/store/store_item.dart';

final List<StoreItem> storeItems = const [
  HealthPotion(
    name: 'Small Health Potion',
    price: 50,
    restoreAmount: 20,
  ),
  HealthPotion(
    name: 'Medium Health Potion',
    price: 120,
    restoreAmount: 50,
  ),
  HealthPotion(
    name: 'Large Health Potion',
    price: 200,
    restoreAmount: 100,
  ),
  MaxHpBoost(
    name: 'HP Boost',
    price: 300,
    hpIncrease: 10,
  ),
  // StoreItem(
  //   name: 'Shield',
  //   description: 'Protect against one streak break',
  //   price: 150,
  //   icon: Icons.shield,
  //   color: Color(0xFF3498DB),
  //   type: 'power',
  // ),
  // StoreItem(
  //   name: 'Double XP Boost',
  //   description: '2x XP for 24 hours',
  //   price: 250,
  //   icon: Icons.flash_on,
  //   color: Color(0xFFF39C12),
  //   type: 'power',
  // ),
  // StoreItem(
  //   name: 'Streak Freeze',
  //   description: 'Freeze your streak for 1 day',
  //   price: 100,
  //   icon: Icons.ac_unit,
  //   color: Color(0xFF1ABC9C),
  //   type: 'power',
  // ),
  // StoreItem(
  //   name: 'Golden Frame',
  //   description: 'Decorate your profile with gold',
  //   price: 500,
  //   icon: Icons.star,
  //   color: Color(0xFFFFD700),
  //   type: 'cosmetic',
  // ),
];
