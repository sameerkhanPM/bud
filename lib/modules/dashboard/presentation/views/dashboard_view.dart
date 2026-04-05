// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:key_change_entertainment/core/extensions/sizedbox_extension.dart';
import 'package:key_change_entertainment/core/managers/theme_manager.dart';
import 'package:key_change_entertainment/modules/auth/presentation/widgets/bg_widget.dart';
import 'package:key_change_entertainment/modules/dashboard/presentation/widgets/product_sheet.dart';

import 'package:key_change_entertainment/modules/music_player/controllers/music_player_controller.dart';

import 'package:key_change_entertainment/modules/music_player/presentation/widgets/mini_player.dart';

class DashboardView extends StatefulWidget {
  final StatefulNavigationShell navigationShell;
  const DashboardView({super.key, required this.navigationShell});

  @override
  State<DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends State<DashboardView>
    with SingleTickerProviderStateMixin {
  static final List<String> _pageIcons = ['home', 'music', 'photo', 'setting'];
  static final List<String> _pageLabels = ['Home', 'Music', 'Photos', 'Settings'];

  late final AnimationController _shineController;
  late final Animation<double> _shineAnimation;

  @override
  void initState() {
    super.initState();
    _shineController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat();
    _shineAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _shineController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _shineController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ColorScheme colorScheme = Theme.of(context).colorScheme;
    bool isDarkMode = Get.find<ThemeManager>().isDarkMode;

    return Scaffold(
      body: Stack(
        children: [
          BgWidget(child: widget.navigationShell),
          Positioned(left: 0, right: 0, bottom: 0, child: const MiniPlayer()),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          decoration: BoxDecoration(
            border: Border(
              top: BorderSide(
                color: colorScheme.onSurface.withValues(alpha: 0.1),
              ),
            ),
            color: isDarkMode
                ? colorScheme.onSurface.withValues(alpha: 0.03)
                : colorScheme.surface,
          ),
          padding: EdgeInsets.only(left: 40, right: 40, bottom: 25),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (int i = 0; i < 5; i++)
                if (i == 2)
                  GestureDetector(
                    onTap: () {
                      HapticFeedback.lightImpact();
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                        builder: (context) => const ProductSheet(),
                      );
                    },
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // matches the 3px indicator height of branch items
                        SizedBox(height: 3),
                        20.height,
                        AnimatedBuilder(
                          animation: _shineAnimation,
                          builder: (context, child) {
                            final v = _shineAnimation.value;
                            final sparkleColor = isDarkMode
                                ? Colors.amber
                                : Colors.amber.shade800;

                            double sparkleOpacity(double phase) {
                              final t = (v + phase) % 1.0;
                              return (t < 0.5 ? t * 2 : (1 - t) * 2).clamp(0.0, 1.0);
                            }

                            Widget sparkle({
                              required double phase,
                              required double size,
                              double? top,
                              double? left,
                              double? right,
                              double? bottom,
                            }) {
                              final op = sparkleOpacity(phase);
                              return Positioned(
                                top: top,
                                bottom: bottom,
                                left: left,
                                right: right,
                                child: Transform.scale(
                                  scale: 0.2 + op * 0.8,
                                  child: Opacity(
                                    opacity: op,
                                    child: Icon(
                                      Icons.star_rounded,
                                      color: sparkleColor,
                                      size: size,
                                    ),
                                  ),
                                ),
                              );
                            }

                            return SizedBox(
                              width: 24,
                              height: 24,
                              child: Stack(
                                clipBehavior: Clip.none,
                                alignment: Alignment.center,
                                children: [
                                  ShaderMask(
                                    blendMode: BlendMode.srcATop,
                                    shaderCallback: (bounds) => LinearGradient(
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                      colors: [
                                        colorScheme.onSurface,
                                        isDarkMode ? Colors.amber : Colors.amber.shade300,
                                        colorScheme.onSurface,
                                      ],
                                      stops: [
                                        (v - 0.3).clamp(0.0, 1.0),
                                        v.clamp(0.0, 1.0),
                                        (v + 0.3).clamp(0.0, 1.0),
                                      ],
                                    ).createShader(bounds),
                                    child: child!,
                                  ),
                                  // top row
                                  sparkle(phase: 0.0,  size: 6, top:  -10, right: -8),
                                  sparkle(phase: 0.15, size: 5, top:  -8,  left:  -6),
                                  sparkle(phase: 0.3,  size: 4, top:  -12, left:  8),
                                  // sides
                                  sparkle(phase: 0.45, size: 5, top:  6,   left:  -12),
                                  sparkle(phase: 0.6,  size: 5, top:  6,   right: -12),
                                  // bottom row
                                  sparkle(phase: 0.7,  size: 4, bottom: -8,  left:  6),
                                  sparkle(phase: 0.8,  size: 6, bottom: -10, right: -6),
                                  sparkle(phase: 0.9,  size: 4, bottom: -6,  left:  -4),
                                ],
                              ),
                            );
                          },
                          child: Icon(
                            Icons.shopping_bag_outlined,
                            color: colorScheme.onSurface,
                            size: 24,
                          ),
                        ),
                        4.height,
                        Text(
                          'Store',
                          style: TextStyle(
                            fontSize: 10,
                            color: colorScheme.onSurface,
                          ),
                        ),
                      ],
                    ),
                  )
                else
                  Builder(
                    builder: (context) {
                      int branchIndex = i > 2 ? i - 1 : i;
                      return GestureDetector(
                        onTap: () {
                          HapticFeedback.lightImpact();
                          widget.navigationShell.goBranch(branchIndex);
                        },
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            AnimatedContainer(
                              duration: Duration(milliseconds: 250),
                              decoration: BoxDecoration(
                                color:
                                    branchIndex ==
                                        widget.navigationShell.currentIndex
                                    ? colorScheme.onSurface
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              height: 3,
                              width: 25,
                            ),
                            20.height,
                            SvgPicture.asset(
                              'assets/icons/${_pageIcons[branchIndex]}_${branchIndex == widget.navigationShell.currentIndex ? 'filled' : 'outlined'}.svg',
                              color: colorScheme.onSurface,
                            ),
                            4.height,
                            Text(
                              _pageLabels[branchIndex],
                              style: TextStyle(
                                fontSize: 10,
                                color: colorScheme.onSurface,
                                fontWeight: branchIndex == widget.navigationShell.currentIndex
                                    ? FontWeight.w600
                                    : FontWeight.normal,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
            ],
          ),
        ),
      ),
      // bottomNavigationBar: ,
    );
  }
}
