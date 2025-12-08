import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:key_change_entertainment/core/extensions/sizedbox_extension.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PrimaryDropDownButton<T> extends StatelessWidget {
  final List<T> items;
  final bool enabled;
  final bool isExpanded;
  final T selectedValue;
  final List<Widget>? prefix;
  final void Function(T?)? onChanged;
  final String? Function(T?)? itemToString;
  const PrimaryDropDownButton({
    super.key,
    required this.items,
    required this.selectedValue,
    this.onChanged,
    this.enabled = true,
    this.isExpanded = false,
    this.prefix,
    this.itemToString,
  });

  @override
  Widget build(BuildContext context) {
    ColorScheme colorScheme = Theme.of(context).colorScheme;
    return DropdownButton<T>(
      borderRadius: BorderRadius.circular(15),
      underline: const SizedBox.shrink(),
      isExpanded: isExpanded,
      isDense: true,
      padding: EdgeInsets.zero,
      focusColor: Colors.transparent,
      value: selectedValue,
      icon: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5),
        child: Icon(
          Icons.keyboard_arrow_down_rounded,
          color: colorScheme.onSurface,
        ),
      ),
      items: items.map((e) {
        int index = items.indexOf(e);
        return DropdownMenuItem<T>(
          value: e,
          child: Row(
            children: [
              if (prefix != null && prefix!.isNotEmpty) prefix![index],
              if (prefix != null && prefix!.isNotEmpty) 10.width,
              Text(
                itemToString?.call(e) ??
                    (e is Enum ? e.name.capitalize! : '$e'),
                style: context.textTheme.labelSmall!.copyWith(
                  color: colorScheme.onSurface.withValues(
                    alpha: enabled ? 0.9 : 0.5,
                  ),
                  fontWeight: FontWeight.bold,
                  fontSize: 12.sp,
                ),
              ),
            ],
          ),
        );
      }).toList(),
      onChanged: onChanged,
    );
  }
}
