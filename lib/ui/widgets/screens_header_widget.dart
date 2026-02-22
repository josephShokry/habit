import 'dart:collection';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:habit/data/riverdrop/providers/user_info_provider.dart';
import 'package:habit/data/riverdrop/providers/user_settings_provider.dart';
import 'package:habit/ui/widgets/header_notification_toast.dart';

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
  // Constants for easy customization
  static const _expandedHeight = 140.0;
  static const _animationDuration = Duration(milliseconds: 400);
  static const _toastDisplayDuration = Duration(seconds: 2);
  static const _contentPadding = EdgeInsets.fromLTRB(24, 20, 24, 16);

  late final AnimationController _controller;
  late final Animation<double> _opacity;
  late final Animation<Offset> _slide;

  final Queue<HeaderNotificationToast> _toastQueue = Queue();
  bool _isShowingToast = false;
  OverlayEntry? _currentOverlayEntry;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: _animationDuration,
    );
    _opacity = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _slide = Tween<Offset>(
      begin: const Offset(0, -1.0),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
  }

  @override
  void dispose() {
    _currentOverlayEntry?.remove();
    _currentOverlayEntry = null;
    _controller.dispose();
    super.dispose();
  }

  void showNotificationToast(HeaderNotificationToast toastWidget) {
    _toastQueue.add(toastWidget);
    if (!_isShowingToast) _processQueue();
  }

  Future<void> _processQueue() async {
    if (_toastQueue.isEmpty) {
      _isShowingToast = false;
      return;
    }

    _isShowingToast = true;
    final toast = _toastQueue.removeFirst();

    if (!mounted) return;

    // Remove previous overlay if exists
    _currentOverlayEntry?.remove();

    // Create new overlay entry
    _currentOverlayEntry = OverlayEntry(
      builder: (context) => _ToastOverlayWidget(
        toast: toast,
        slide: _slide,
        opacity: _opacity,
      ),
    );

    // Insert into overlay
    Overlay.of(context).insert(_currentOverlayEntry!);

    // Animate
    await _controller.forward(from: 0);
    await Future.delayed(_toastDisplayDuration);
    await _controller.reverse();

    // Remove from overlay
    _currentOverlayEntry?.remove();
    _currentOverlayEntry = null;

    _processQueue();
  }

  @override
  Widget build(BuildContext context) {
    // Listen for coin changes
    ref.listen<int>(
      userInfoProvider.select((u) => u.coins),
      (previous, next) {
        final diff = next - (previous ?? 0);
        if (diff != 0) {
          showNotificationToast(CoinNotificationToast(value: diff));
        }
      },
    );

    // Listen for XP changes
    ref.listen<int>(
      userInfoProvider.select((u) => u.currentTotalXp()),
      (previous, next) {
        final diff = next - (previous ?? 0);
        if (diff != 0) {
          showNotificationToast(XpNotificationToast(value: diff));
        }
      },
    );

    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SliverAppBar(
      expandedHeight: _expandedHeight,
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
            background: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: isDark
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
                  padding: _contentPadding,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Text(
                              widget.screenTitle,
                              style: Theme.of(context)
                                  .textTheme
                                  .displayLarge
                                  ?.copyWith(
                                    color: Colors.white,
                                    letterSpacing: -0.5,
                                  ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 8),
                          IconButton(
                            icon: Icon(
                              isDark
                                  ? Icons.light_mode_rounded
                                  : Icons.dark_mode_rounded,
                              color: Colors.white,
                            ),
                            onPressed: () => widget.ref
                                .read(userSettingsNotifierProvider.notifier)
                                .toggleTheme(),
                            tooltip: isDark ? 'Light mode' : 'Dark mode',
                          ),
                        ],
                      ),
                      if (widget.children.isNotEmpty) ...[
                        const SizedBox(height: 8),
                        ...widget.children,
                      ],
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// ==================== Toast Overlay Widget ====================

class _ToastOverlayWidget extends StatelessWidget {
  const _ToastOverlayWidget({
    required this.toast,
    required this.slide,
    required this.opacity,
  });

  final HeaderNotificationToast toast;
  final Animation<Offset> slide;
  final Animation<double> opacity;

  @override
  Widget build(BuildContext context) {
    final statusBarHeight = MediaQuery.of(context).padding.top;
    final appBarHeight = kToolbarHeight;

    return Positioned(
      // Fixed position: just below the collapsed app bar
      top: statusBarHeight + appBarHeight + 12,
      left: 0,
      right: 0,
      child: SlideTransition(
        position: slide,
        child: FadeTransition(
          opacity: opacity,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Align(
              alignment: Alignment.topCenter,
              child: toast,
            ),
          ),
        ),
      ),
    );
  }
}