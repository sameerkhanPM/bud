import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:key_change_entertainment/core/components/primary_button.dart';
import 'package:key_change_entertainment/core/components/smooth_corner/smooth_rectangle_border.dart';
import 'package:key_change_entertainment/core/constants/app_assets.dart';
import 'package:key_change_entertainment/core/extensions/sizedbox_extension.dart';
import 'package:key_change_entertainment/core/helper/app_utils.dart';
import 'package:key_change_entertainment/modules/home/presentation/widgets/theme_mode_switch.dart';
import 'package:key_change_entertainment/modules/music_player/presentation/modals/upload_image_modal.dart';
import 'package:key_change_entertainment/modules/photos/controllers/photo_controller.dart';
import 'package:key_change_entertainment/modules/photos/presentation/widgets/full_screen_image_viewer.dart';

class PhotoView extends StatelessWidget {
  const PhotoView.builder(
    BuildContext context,
    GoRouterState state, {
    super.key,
  });

  static final String name = 'photo';
  static final String path = '/photo';

  @override
  Widget build(BuildContext context) {
    ColorScheme colorScheme = Theme.of(context).colorScheme;
    TextTheme textTheme = Theme.of(context).textTheme;
    return GetBuilder(
      init: PhotoController(),
      builder: (controller) {
        return SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 15, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      'My Pet Gallery',
                      style: textTheme.headlineMedium!.copyWith(
                        fontSize: 20.sp,
                      ),
                    ),
                    Spacer(),
                    SvgPicture.asset(
                      AppAssets.searchIcon,
                      color: colorScheme.onSurface,
                    ),
                    20.width,
                    ThemeModeSwitch(),
                  ],
                ),
                20.height,
                PrimaryButton(
                  labelText: 'Add Photo',
                  onPressed: () {
                    AppUtils.showAppBottomSheet(
                      context: context,
                      child: UploadImageModal(
                        onCameraTap: () =>
                            controller.pickImage(ImageSource.camera),
                        onGalleryTap: () =>
                            controller.pickImage(ImageSource.gallery),
                      ),
                    );
                  },
                  isExpanded: true,
                  icon: Icon(Icons.add, color: colorScheme.onPrimary),
                ),
                20.height,
                AnimationLimiter(
                  child: GridView.count(
                    crossAxisCount: 3,
                    shrinkWrap: true,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    physics: const NeverScrollableScrollPhysics(),
                    children: List.generate(controller.photos.length, (
                      int index,
                    ) {
                      String photoPath = controller.photos[index];
                      bool isAsset = photoPath.startsWith('assets/');

                      return AnimationConfiguration.staggeredGrid(
                        position: index,
                        duration: const Duration(milliseconds: 375),
                        columnCount: 3,
                        child: ScaleAnimation(
                          child: FadeInAnimation(
                            child: GestureDetector(
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (context) => FullScreenImageViewer(
                                      initialIndex: index,
                                      photos: controller.photos,
                                    ),
                                  ),
                                );
                              },
                              child: Container(
                                height: 115,
                                width: 115,
                                clipBehavior: Clip.hardEdge,
                                decoration: ShapeDecoration(
                                  shape: SmoothRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                    smoothness: 1,
                                  ),
                                ),
                                child: isAsset
                                    ? Image.asset(
                                        photoPath,
                                        fit: BoxFit.cover,
                                        height: 115,
                                        width: 115,
                                      )
                                    : Image.file(
                                        File(photoPath),
                                        fit: BoxFit.cover,
                                        height: 115,
                                        width: 115,
                                      ),
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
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
