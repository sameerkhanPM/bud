import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'dart:html' as html;

class WebImagePicker extends StatefulWidget {
  const WebImagePicker({
    super.key,
    this.size = 160,
    this.currentImage,
    this.onChanged,
    this.borderRadius = 12,
    this.backgroundColor,
    this.placeholder,
    this.fit = BoxFit.cover,
    this.semanticLabel,
    this.enabled = true,
    this.allowedExtensions,
  });

  final double size;

  final String? currentImage;

  final ValueChanged<Uint8List>? onChanged;

  final double borderRadius;

  final Color? backgroundColor;

  final Widget? placeholder;

  final BoxFit fit;

  final String? semanticLabel;

  final bool enabled;

  final List<String>? allowedExtensions;

  @override
  State<WebImagePicker> createState() => _WebImagePickerState();
}

class _WebImagePickerState extends State<WebImagePicker> {
  Uint8List? _pickedBytes;
  bool _isHovering = false;

  @override
  Widget build(BuildContext context) {
    final Color effectiveBackground = widget.backgroundColor ??
        Theme.of(context).colorScheme.surfaceVariant.withOpacity(0.2);
    final bool hasPicked = _pickedBytes != null;
    final bool hasInitialNetwork = !hasPicked &&
        (widget.currentImage != null && widget.currentImage!.isNotEmpty);

    final Widget content;
    if (hasPicked) {
      content = ClipRRect(
        borderRadius: BorderRadius.circular(widget.borderRadius),
        child: Semantics(
          label: widget.semanticLabel,
          child: Image.memory(
            _pickedBytes!,
            width: widget.size,
            height: widget.size,
            fit: widget.fit,
          ),
        ),
      );
    } else if (hasInitialNetwork) {
      content = ClipRRect(
        borderRadius: BorderRadius.circular(widget.borderRadius),
        child: Semantics(
          label: widget.semanticLabel,
          child: Image.network(
            widget.currentImage!,
            width: widget.size,
            height: widget.size,
            fit: widget.fit,
          ),
        ),
      );
    } else {
      content = Container(
        width: widget.size,
        height: widget.size,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: effectiveBackground,
          borderRadius: BorderRadius.circular(widget.borderRadius),
        ),
        child: widget.placeholder ??
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.image_outlined,
                    size: 28,
                    color: Theme.of(context)
                        .colorScheme
                        .onSurface
                        .withOpacity(0.7)),
                const SizedBox(height: 8),
                Text(
                  'Upload image',
                  style: Theme.of(context).textTheme.labelMedium!.copyWith(
                        color: Theme.of(context)
                            .colorScheme
                            .onSurface
                            .withOpacity(0.7),
                      ),
                ),
              ],
            ),
      );
    }

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovering = true),
      onExit: (_) => setState(() => _isHovering = false),
      cursor:
          widget.enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
      child: GestureDetector(
        onTap: widget.enabled ? _pickImageFromBrowser : null,
        child: CustomPaint(
          painter: _DottedBorderPainter(
            color: _borderColor(context),
            radius: widget.borderRadius,
            strokeWidth: 0.5,
            dashLength: 10,
            dashGap: 5,
          ),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 120),
            curve: Curves.easeOut,
            width: widget.size,
            height: widget.size,
            foregroundDecoration: BoxDecoration(
              borderRadius: BorderRadius.circular(widget.borderRadius),
              color: widget.enabled
                  ? (_isHovering ? Colors.black.withOpacity(0.02) : null)
                  : Colors.black.withOpacity(0.04),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(widget.borderRadius),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  content,
                  if (widget.enabled &&
                      (_isHovering || hasPicked || hasInitialNetwork))
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.35),
                          borderRadius: BorderRadius.vertical(
                            bottom: Radius.circular(widget.borderRadius),
                          ),
                        ),
                        child: Text(
                          hasPicked ? 'Change image' : 'Select image',
                          style: Theme.of(context)
                              .textTheme
                              .labelMedium
                              ?.copyWith(color: Colors.white, fontSize: 15),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Color _borderColor(BuildContext context) {
    final Color base = Theme.of(context).colorScheme.outline;
    if (!widget.enabled) return base.withOpacity(0.5);
    return _isHovering ? Theme.of(context).colorScheme.primary : base;
  }

  Future<void> _pickImageFromBrowser() async {
    if (!kIsWeb) {
      return;
    }

    final html.FileUploadInputElement input = html.FileUploadInputElement();
    input.accept = widget.allowedExtensions?.join(',') ?? 'image/*';
    input.multiple = false;

    input.onChange.listen((event) async {
      final files = input.files;
      if (files == null || files.isEmpty) return;
      final html.File file = files.first;

      final reader = html.FileReader();
      reader.readAsArrayBuffer(file);
      await reader.onLoadEnd.first;

      final Uint8List bytes = reader.result as Uint8List;
      if (!mounted) return;
      setState(() {
        _pickedBytes = bytes;
      });
      widget.onChanged?.call(bytes);
    });

    input.click();
  }
}

class _DottedBorderPainter extends CustomPainter {
  _DottedBorderPainter({
    required this.color,
    required this.radius,
    required this.strokeWidth,
    required this.dashLength,
    required this.dashGap,
  });

  final Color color;
  final double radius;
  final double strokeWidth;
  final double dashLength;
  final double dashGap;

  @override
  void paint(Canvas canvas, Size size) {
    final RRect rrect = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(radius),
    );

    final Path path = Path()..addRRect(rrect);
    final ui.PathMetrics metrics = path.computeMetrics(forceClosed: false);
    final Paint paint = Paint()
      ..style = PaintingStyle.stroke
      ..color = color
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    for (final ui.PathMetric metric in metrics) {
      double distance = 0.0;
      while (distance < metric.length) {
        final double segmentLength =
            dashLength.clamp(0.0, metric.length - distance);
        final Path extractPath =
            metric.extractPath(distance, distance + segmentLength);
        canvas.drawPath(extractPath, paint);
        distance += segmentLength + dashGap;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DottedBorderPainter oldDelegate) {
    return color != oldDelegate.color ||
        radius != oldDelegate.radius ||
        strokeWidth != oldDelegate.strokeWidth ||
        dashLength != oldDelegate.dashLength ||
        dashGap != oldDelegate.dashGap;
  }
}
