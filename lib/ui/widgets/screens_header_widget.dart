import 'dart:collection';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:habit/data/riverdrop/providers/user_info_provider.dart';
import 'package:habit/data/riverdrop/providers/user_settings_provider.dart';
import 'package:habit/ui/widgets/coin_toast.dart';

class ScreensHeaderWidget extends ConsumerStatefulWidget {
  const ScreensHeaderWidget({
    super.key,
    required this.ref,
    required this.screenTitle,
    this.children = const [],
  });

  final WidgetRef ref;
  final String screenTitle;
  final List<Widget> children;

  @override
  ConsumerState<ScreensHeaderWidget> createState() => ScreensHeaderWidgetState();
}

class ScreensHeaderWidgetState extends ConsumerState<ScreensHeaderWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacity;
  late final Animation<Offset> _slide;

  final Queue<int> _toastQueue = Queue();
  bool _isShowingToast = false;
  int _currentCoins = 0;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );
    _opacity = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _slide = Tween<Offset>(
      begin: const Offset(0, -0.5),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void showCoinToast(int coins) {
    _toastQueue.add(coins);
    if (!_isShowingToast) _processQueue();
  }

  Future<void> _processQueue() async {
    if (_toastQueue.isEmpty) {
      _isShowingToast = false;
      return;
    }

    _isShowingToast = true;
    final coins = _toastQueue.removeFirst();

    if (!mounted) return;
    setState(() => _currentCoins = coins);

    await _controller.forward(from: 0);
    await Future.delayed(const Duration(seconds: 2));
    await _controller.reverse();

    _processQueue(); // process next in queue
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<int>(
      userInfoProvider.select((u) => u.coins),
      (previous, next) {
        final diff = next - (previous ?? 0);
        if (diff != 0) showCoinToast(diff);
      },
    );

    return SliverAppBar(
      expandedHeight: 140,
      floating: false,
      pinned: true,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      flexibleSpace: LayoutBuilder(
        builder: (context, constraints) {
          final isCollapsed = constraints.biggest.height <=
              kToolbarHeight + MediaQuery.of(context).padding.top;

          return FlexibleSpaceBar(
            title: isCollapsed
                ? Text(
                    widget.screenTitle,
                    style: Theme.of(context).textTheme.titleLarge,
                  )
                : null,
            titlePadding: const EdgeInsets.only(left: 16, bottom: 16),
            background: Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: Theme.of(context).brightness == Brightness.dark
                          ? [
                              const Color(0xFF1E293B),
                              const Color(0xFF334155),
                            ]
                          : [
                              Theme.of(context).colorScheme.primary,
                              Theme.of(context).colorScheme.secondary,
                            ],
                    ),
                  ),
                  child: SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(24, 20, 24, 5),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                widget.screenTitle,
                                style: Theme.of(context)
                                    .textTheme
                                    .displayLarge
                                    ?.copyWith(color: Colors.white),
                              ),
                              IconButton(
                                icon: Icon(
                                  Theme.of(context).brightness == Brightness.dark
                                      ? Icons.light_mode_rounded
                                      : Icons.dark_mode_rounded,
                                  color: Colors.white,
                                ),
                                onPressed: widget.ref
                                    .read(userSettingsNotifierProvider.notifier)
                                    .toggleTheme,
                              ),
                            ],
                          ),
                          ...widget.children,
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 12,
                  left: 0,
                  right: 0,
                  child: SlideTransition(
                    position: _slide,
                    child: FadeTransition(
                      opacity: _opacity,
                      child: Center(
                        child: CoinToast(coins: _currentCoins),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}