import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:key_change_entertainment/core/components/smooth_corner/smooth_rectangle_border.dart';
import 'package:key_change_entertainment/core/constants/app_assets.dart';
import 'package:key_change_entertainment/core/extensions/sizedbox_extension.dart';

class UploadImageModal extends StatelessWidget {
  final String? title;
  final VoidCallback? onCameraTap;
  final VoidCallback? onGalleryTap;

  const UploadImageModal({
    super.key,
    this.title,
    this.onCameraTap,
    this.onGalleryTap,
  });

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(15),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text(
            title ?? 'Upload Pet Photo',
            style: textTheme.headlineMedium!.copyWith(fontSize: 20.sp),
          ),
          20.height,
          actionButton(
            title: 'Take a Photo',
            icon: AppAssets.cameraIcon,
            onTap: () {
              Navigator.pop(context);
              if (onCameraTap != null) onCameraTap!();
            },
          ),
          10.height,
          actionButton(
            title: 'Choose from Gallery',
            icon: AppAssets.photoOutlined,
            onTap: () {
              Navigator.pop(context);
              if (onGalleryTap != null) onGalleryTap!();
            },
          ),
          20.height,
        ],
      ),
    );
  }

  Widget actionButton({
    required String title,
    required String icon,
    required VoidCallback onTap,
  }) {
    return Builder(
      builder: (context) {
        ColorScheme colorScheme = Theme.of(context).colorScheme;
        TextTheme textTheme = Theme.of(context).textTheme;
        return GestureDetector(
          onTap: onTap,
          child: Container(
            padding: EdgeInsets.symmetric(vertical: 12, horizontal: 15),
            decoration: ShapeDecoration(
              shape: SmoothRectangleBorder(
                borderRadius: BorderRadius.circular(10),
                smoothness: 1,
                side: BorderSide(
                  color: colorScheme.onSurface.withValues(alpha: 0.1),
                ),
              ),
            ),
            child: Row(
              children: [
                SvgPicture.asset(
                  icon,
                  color: colorScheme.onSurface,
                  height: 18,
                  width: 18,
                ),
                10.width,
                Text(
                  title,
                  style: textTheme.labelMedium!.copyWith(
                    fontWeight: FontWeight.normal,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
