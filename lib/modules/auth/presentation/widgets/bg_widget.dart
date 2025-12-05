import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:key_change_entertainment/core/constants/app_assets.dart';

class BgWidget extends StatefulWidget {
  final Widget child;
  const BgWidget({super.key, required this.child});

  @override
  State<BgWidget> createState() => _BgWidgetState();
}

class _BgWidgetState extends State<BgWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ColorScheme colorScheme = Theme.of(context).colorScheme;

    return Stack(
      children: [
        /// 🔥 Animated Infinite Rotation Background
        RotationTransition(
          turns: _controller,
          child: SvgPicture.asset(
            AppAssets.bgArt,
            width: MediaQuery.of(context).size.width * 1.5, // optional scale
          ),
        ),

        /// Blur overlay
        BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 48.6, sigmaY: 48.6),
          child: Container(
            color: colorScheme.surface.withValues(alpha: 0.5),
            height: double.infinity,
            width: double.infinity,
          ),
        ),

        /// Foreground content
        widget.child,
      ],
    );
  }
}
