import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:key_change_entertainment/core/components/text_field.dart';
import 'package:key_change_entertainment/core/constants/app_assets.dart';
import 'package:key_change_entertainment/core/extensions/sizedbox_extension.dart';
import 'package:key_change_entertainment/modules/home/presentation/widgets/theme_mode_switch.dart';

class AppBarWidget extends StatefulWidget {
  const AppBarWidget({
    super.key,
    required ValueNotifier<String> title,
    required this.textTheme,
    required this.colorScheme,
    this.searchController,
    this.hintText,
    this.onChanged,
    this.showSearch = true,
  }) : _title = title;

  final ValueNotifier<String> _title;
  final TextTheme textTheme;
  final ColorScheme colorScheme;
  final TextEditingController? searchController;
  final String? hintText;
  final void Function(String?)? onChanged;
  final bool showSearch;

  @override
  State<AppBarWidget> createState() => _AppBarWidgetState();
}

class _AppBarWidgetState extends State<AppBarWidget> {
  final ValueNotifier<bool> _isSearch = ValueNotifier(false);
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {});
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: _isSearch,
      builder: (context, value, child) {
        if (value &&
            widget.showSearch &&
            widget.searchController != null &&
            widget.hintText != null &&
            widget.onChanged != null) {
          return Row(
            children: [
              Expanded(
                child: ApierTextField(
                  controller: widget.searchController!,
                  hintText: widget.hintText,
                  onChanged: widget.onChanged,
                ),
              ),
              10.w.horizontalSpace,
              GestureDetector(
                onTap: () {
                  HapticFeedback.lightImpact();
                  _isSearch.value = !_isSearch.value;
                  widget.searchController?.clear();
                  widget.onChanged?.call(null);
                },
                child: Icon(
                  Icons.close,
                  color: widget.colorScheme.primary,
                  size: 28.sp,
                ),
              ),
            ],
          );
        }
        return Row(
          children: [
            Expanded(
              child: ValueListenableBuilder(
                valueListenable: widget._title,
                builder: (context, value, child) {
                  return Text(
                    value,
                    style: widget.textTheme.headlineMedium!.copyWith(
                      fontSize: 16.sp,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  );
                },
              ),
            ),
            if (widget.showSearch &&
                widget.searchController != null &&
                widget.hintText != null &&
                widget.onChanged != null) ...[
              GestureDetector(
                onTap: () {
                  HapticFeedback.lightImpact();
                  _isSearch.value = !_isSearch.value;
                },
                child: SvgPicture.asset(
                  AppAssets.searchIcon,
                  color: widget.colorScheme.onSurface,
                ),
              ),
              20.width,
            ],
            ThemeModeSwitch(),
          ],
        );
      },
    );
  }
}
