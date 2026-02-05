import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:habit/core/utils/logger.dart';
import 'package:habit/data/models/store/store_item.dart';
import 'package:habit/data/riverdrop/providers/user_info_provider.dart';
import 'package:habit/data/models/store/store.dart';
import 'package:habit/ui/widgets/screens_header_widget.dart';

class StoreScreen extends ConsumerStatefulWidget {
  const StoreScreen({super.key});

  @override
  ConsumerState<StoreScreen> createState() => _StoreScreenState();
}

class _StoreScreenState extends ConsumerState<StoreScreen> {
  String selectedCategory = 'all';

  List<StoreItem> get filteredItems {
    if (selectedCategory == 'all') return storeItems;
    return storeItems.where((item) => item.type == selectedCategory).toList();
  }

  void _purchaseItem(StoreItem item) {
    final userInfo = ref.read(userInfoProvider);
    
    if (userInfo.coins < item.price) {
      _showSnackBar(
        'Not enough coins! You need ${item.price - userInfo.coins} more coins.',
        isError: true,
      );
      return;
    }

    // Show confirmation dialog
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Purchase ${item.name}?'),
        content: Text(
          'This will cost ${item.price} coins.\n\n${item.description}',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              // Deduct coins
              ref.read(userInfoProvider.notifier).consumeCoins(item.price);
              
              item.applyEffect(ref);
              logger.i('store_purchase: user purchased ${item.name} for ${item.price} coins');
              
              Navigator.pop(context);
              _showSnackBar('Successfully purchased ${item.name}!');
            },
            child: const Text('Purchase'),
          ),
        ],
      ),
    );
  }

  void _showCoinsInfoDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(
              Icons.monetization_on,
              color: Colors.amber[700],
              size: 28,
            ),
            const SizedBox(width: 12),
            const Text('How to Earn Coins'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _CoinInfoItem(
              icon: Icons.login_rounded,
              title: 'Daily Login',
              description: 'Get 1 coin every day you open the app',
              coins: 1,
            ),
            const SizedBox(height: 16),
            _CoinInfoItem(
              icon: Icons.check_circle_rounded,
              title: 'Complete All Habits',
              description: 'Get 10 coins when you complete all habits from the previous day',
              coins: 10,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Got it!'),
          ),
        ],
      ),
    );
  }

  void _showSnackBar(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red : Colors.green,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final userCoins = ref.watch(userInfoProvider.select((u) => u.coins));

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Modern App Bar with gradient
          ScreensHeaderWidget(
            ref: ref, 
            screenTitle: "Store",
            children: [
              // Coins display
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    margin: const EdgeInsets.only(bottom: 4),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.3),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.monetization_on,
                          color: Colors.amber[300],
                          size: 24,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '$userCoins',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 4),
                        const Text(
                          'coins',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(width: 8),
                        InkWell(
                          onTap: _showCoinsInfoDialog,
                          borderRadius: BorderRadius.circular(20),
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            child: Icon(
                              Icons.info_outline_rounded,
                              color: Colors.white70,
                              size: 20,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ]
          ),
          
          // Store Items Grid - Adaptive
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 100), // Extra bottom padding for navigation bar
            sliver: SliverLayoutBuilder(
              builder: (context, constraints) {
                // Calculate number of columns based on screen width
                final screenWidth = constraints.crossAxisExtent;
                int crossAxisCount;
                
                if (screenWidth >= 600) {
                  // Tablet or larger
                  crossAxisCount = 3;
                } else if (screenWidth >= 400) {
                  // Large phones
                  crossAxisCount = 2;
                } else {
                  // Small phones
                  crossAxisCount = 2;
                }
                
                return SliverGrid(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    childAspectRatio: 0.68, // Adjusted for better proportions
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                  ),
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final item = filteredItems[index];
                      final canAfford = userCoins >= item.price;

                      return _StoreItemCard(
                        item: item,
                        canAfford: canAfford,
                        onPurchase: () => _purchaseItem(item),
                      );
                    },
                    childCount: filteredItems.length,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// Coin Info Item Widget for Dialog
class _CoinInfoItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final int coins;

  const _CoinInfoItem({
    required this.icon,
    required this.title,
    required this.description,
    required this.coins,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primaryContainer,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            icon,
            color: Theme.of(context).colorScheme.primary,
            size: 24,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.amber.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.monetization_on,
                          color: Colors.amber[700],
                          size: 14,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '+$coins',
                          style: TextStyle(
                            color: Colors.amber[900],
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context)
                          .colorScheme
                          .onSurface
                          .withOpacity(0.7),
                    ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// Store Item Card Widget with Fixed Height
class _StoreItemCard extends StatelessWidget {
  final StoreItem item;
  final bool canAfford;
  final VoidCallback onPurchase;

  const _StoreItemCard({
    required this.item,
    required this.canAfford,
    required this.onPurchase,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        onTap: canAfford ? onPurchase : null,
        child: LayoutBuilder(
          builder: (context, constraints) {
            // Card content with fixed internal structure
            return SizedBox(
              height: constraints.maxHeight,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Icon - Fixed size
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: item.color.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        item.icon,
                        color: item.color,
                        size: 32,
                      ),
                    ),
                    
                    const SizedBox(height: 12),
                    
                    // Name - Fixed height for 2 lines
                    SizedBox(
                      height: 44,
                      child: Text(
                        item.name,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              height: 1.2,
                            ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),

                    const SizedBox(height: 4),

                    // Description - Fixed height for 2 lines
                    SizedBox(
                      height: 32,
                      child: Text(
                        item.description,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Theme.of(context)
                                  .colorScheme
                                  .onSurface
                                  .withOpacity(0.6),
                              height: 1.3,
                            ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  
                    // Spacer to push button to bottom
                    const Spacer(),
                    
                    // Price button - Fixed height
                    SizedBox(
                      width: double.infinity,
                      height: 36,
                      child: FilledButton.icon(
                        onPressed: canAfford ? onPurchase : null,
                        icon: Icon(
                          Icons.monetization_on,
                          size: 16,
                          color: canAfford ? Colors.amber[300] : null,
                        ),
                        label: Text('${item.price}'),
                        style: FilledButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                          backgroundColor: canAfford
                              ? Theme.of(context).colorScheme.primary
                              : Theme.of(context).colorScheme.surfaceContainerHighest,
                          foregroundColor: canAfford
                              ? Theme.of(context).colorScheme.onPrimary
                              : Theme.of(context)
                                  .colorScheme
                                  .onSurface
                                  .withOpacity(0.38),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}