// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:key_change_entertainment/core/components/hover_widget.dart';
import 'package:key_change_entertainment/core/components/primary_button.dart';
import 'package:key_change_entertainment/core/extensions/sizedbox_extension.dart';
import 'package:flutter/material.dart';

class ActionWidget {
  final String actionText;
  final Widget? prefix;
  final VoidCallback? action;

  const ActionWidget({
    required this.actionText,
    this.action,
    this.prefix,
  });
}

/// Represents a breadcrumb item (like “Workspaces > MyWorkspace”)
class BreadcrumbItem {
  final String label;
  final VoidCallback? onTap;

  const BreadcrumbItem({
    required this.label,
    this.onTap,
  });
}

class PageHeader extends StatelessWidget {
  final List<BreadcrumbItem>? breadcrumbs;
  final String? title; // fallback if breadcrumbs not provided
  final ActionWidget? actionWidget;
  final Widget? trailing;
  final Widget? leading;

  const PageHeader({
    super.key,
    this.title,
    this.breadcrumbs,
    this.actionWidget,
    this.trailing,
    this.leading,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    Widget titleWidget;

    // If breadcrumbs are provided, render them
    if (breadcrumbs != null && breadcrumbs!.isNotEmpty) {
      titleWidget = Wrap(
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          for (int i = 0; i < breadcrumbs!.length; i++) ...[
            GestureDetector(
              onTap: breadcrumbs![i].onTap,
              child: MouseRegion(
                cursor: breadcrumbs![i].onTap != null
                    ? SystemMouseCursors.click
                    : SystemMouseCursors.basic,
                child: HoverWidget(builder: (onHover) {
                  return Text(
                    breadcrumbs![i].label,
                    style: textTheme.labelMedium!.copyWith(
                      fontWeight: FontWeight.w500,
                      decoration: onHover && breadcrumbs![i].onTap != null
                          ? TextDecoration.underline
                          : null,
                      decorationColor: onHover && breadcrumbs![i].onTap != null
                          ? colorScheme.primary
                          : null,
                      color: breadcrumbs![i].onTap != null
                          ? colorScheme.primary
                          : colorScheme.onSurface.withValues(alpha: 0.7),
                      fontSize: 20,
                    ),
                  );
                }),
              ),
            ),
            if (i < breadcrumbs!.length - 1)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6.0),
                child: Icon(
                  Icons.chevron_right_rounded,
                  color: colorScheme.onSurface.withValues(alpha: 0.5),
                  size: 20,
                  weight: 1,
                ),
              ),
          ],
        ],
      );
    } else {
      // Fallback to single title
      titleWidget = Text(
        title ?? '',
        style: textTheme.labelMedium!.copyWith(
          fontWeight: FontWeight.w500,
          color: colorScheme.onSurface.withValues(alpha: 0.7),
          fontSize: 22,
        ),
      );
    }

    return Row(
      children: <Widget>[
        titleWidget,
        if (leading != null) 20.width,
        if (leading != null)
          Expanded(
            flex: 1,
            child: leading!,
          ),
        const Expanded(flex: 1, child: SizedBox.shrink()),
        if (actionWidget != null) 10.width,
        if (actionWidget != null)
          PrimaryButton(
            isPrimary: false,
            onPressed: actionWidget!.action ?? () {},
            labelText: actionWidget!.actionText,
            icon: actionWidget?.prefix,
            labelColor: colorScheme.onSurface.withValues(alpha: 0.7),
            borderRadius: 10,
          ),
        if (trailing != null) 10.width,
        if (trailing != null) trailing!,
      ],
    );
  }
}
