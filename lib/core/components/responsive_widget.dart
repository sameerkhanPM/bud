import 'package:flutter/material.dart';

class ResponsiveWidget extends StatefulWidget {
  final Widget mobile;
  final Widget tablet;
  final Widget desktop;

  const ResponsiveWidget({
    super.key,
    required this.mobile,
    required this.tablet,
    required this.desktop,
  });

  static bool isMobile(BuildContext context) {
    return MediaQuery.sizeOf(context).width <= 600;
  }

  static bool isTablet(BuildContext context) {
    return MediaQuery.sizeOf(context).width > 600 &&
        MediaQuery.sizeOf(context).width <= 1200;
  }

  static bool isDesktop(BuildContext context) {
    return MediaQuery.sizeOf(context).width > 1200;
  }

  @override
  State<ResponsiveWidget> createState() => _ResponsiveWidgetState();
}

class _ResponsiveWidgetState extends State<ResponsiveWidget> {
  @override
  void didUpdateWidget(covariant ResponsiveWidget oldWidget) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {});
    });
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      if (constraints.maxWidth <= 600) {
        return widget.mobile;
      } else if (constraints.maxWidth <= 1200) {
        return widget.tablet;
      } else {
        return widget.desktop;
      }
    });
  }
}
