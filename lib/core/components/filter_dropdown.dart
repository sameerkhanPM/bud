import 'package:flutter/material.dart';

class FilterDropdown<T> extends StatelessWidget {
  final List<T> items;
  final T? value;
  final ValueChanged<T?>? onChanged;
  final String? Function(T?)? itemToString;
  final String? hint;
  final Widget? icon;

  const FilterDropdown(
      {super.key,
      required this.items,
      this.value,
      this.onChanged,
      this.itemToString,
      this.hint,
      this.icon});

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    ColorScheme colorScheme = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: colorScheme.onSurface.withValues(alpha: 0.1),
        ),
        borderRadius: BorderRadius.circular(5),
      ),
      child: DropdownButton<T>(
        focusColor: colorScheme.onSurface.withValues(alpha: 0.1),
        // dropdownColor: colorScheme.onSurface.withValues(alpha:0.1),
        value: value,

        padding: const EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 5,
        ),

        isDense: true,
        isExpanded: false,

        icon: Padding(
          padding: const EdgeInsets.only(
            left: 15,
          ),
          child: icon,
        ),
        borderRadius: BorderRadius.circular(5),
        underline: const SizedBox.shrink(),
        style: textTheme.labelMedium!.copyWith(
          fontWeight: FontWeight.normal,
          fontSize: 10,
          color: colorScheme.onSurface,
        ),
        hint: Text(
          hint ?? '',
          style: textTheme.labelMedium!.copyWith(
            fontWeight: FontWeight.normal,
            fontSize: 12,
            color: colorScheme.onSurface,
          ),
        ),
        items: items.map((T value) {
          return DropdownMenuItem<T>(
            value: value,
            child: Text(
              itemToString?.call(value) ?? value.toString(),
              style: textTheme.labelMedium!.copyWith(
                fontWeight: FontWeight.normal,
                fontSize: 12,
                color: colorScheme.onSurface,
              ),
            ),
          );
        }).toList(),
        onChanged: onChanged,
      ),
    );
  }
}
