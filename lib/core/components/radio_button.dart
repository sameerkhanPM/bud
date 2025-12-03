import 'package:flutter/material.dart';

class RadioButton extends StatelessWidget {
  final Function(bool) onChange;
  final bool value;
  const RadioButton({super.key, required this.onChange, required this.value});

  void toggleState() {
    onChange(value);
  }

  @override
  Widget build(BuildContext context) {
    ColorScheme colorScheme = Theme.of(context).colorScheme;

    return GestureDetector(
      onTap: toggleState,
      child: Container(
        height: 20,
        width: 20,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: colorScheme.primary, width: 1),
        ),
        padding: EdgeInsets.all(3),
        child: AnimatedContainer(
          duration: Duration(milliseconds: 250),
          decoration: BoxDecoration(
            color: value ? colorScheme.primary : Colors.transparent,
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }
}
