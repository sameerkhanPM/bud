import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:go_router/go_router.dart';
import 'package:key_change_entertainment/config/theme/app_colors.dart';
import 'package:key_change_entertainment/core/components/primary_animated_list.dart';
import 'package:key_change_entertainment/core/components/smooth_corner/smooth_rectangle_border.dart';
import 'package:key_change_entertainment/core/constants/app_assets.dart';
import 'package:key_change_entertainment/core/extensions/sizedbox_extension.dart';
import 'package:key_change_entertainment/core/helper/app_utils.dart';
import 'package:key_change_entertainment/core/utils/toastification.dart';
import 'package:key_change_entertainment/modules/music_player/controllers/music_player_controller.dart';
import 'package:key_change_entertainment/modules/music_player/presentation/modals/upload_image_modal.dart';

class InvisibleSliderThumbShape extends RoundSliderThumbShape {
  const InvisibleSliderThumbShape({
    super.enabledThumbRadius = 8.0,
  });

  @override
  void paint(
    PaintingContext context,
    Offset center, {
    required Animation<double> activationAnimation,
    required Animation<double> enableAnimation,
    required bool isDiscrete,
    required TextPainter labelPainter,
    required RenderBox parentBox,
    required SliderThemeData sliderTheme,
    required TextDirection textDirection,
    required double value,
    required double textScaleFactor,
    required Size sizeWithOverflow,
  }) {
    // Draw nothing - invisible thumb, but hit area is preserved
  }
}

class MusicPlayer extends StatelessWidget {
  const MusicPlayer.builder(
    BuildContext context,
    GoRouterState state, {
    super.key,
  });

  static final String path = '/music-player';
  static final String name = 'music-player';

  @override
  Widget build(BuildContext context) {
    ColorScheme colorScheme = Theme.of(context).colorScheme;
    TextTheme textTheme = Theme.of(context).textTheme;

    return GetBuilder(
      init: MusicPlayerController(),
      builder: (controller) {
        return Scaffold(
          body: Stack(
            children: [
              Image.asset(
                'assets/images/dummy_image_1.png',
                fit: BoxFit.fill,
                height: double.infinity,
                width: double.infinity,
              ),
              BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 48.6, sigmaY: 48.6),
                child: Container(
                  color: colorScheme.surface.withValues(alpha: 0.2),
                  height: double.infinity,
                  width: double.infinity,
                ),
              ),
              SafeArea(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                  child: PrimaryAnimatedList(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconButton(
                            onPressed: context.pop,
                            icon: Icon(
                              Platform.isIOS
                                  ? Icons.arrow_back_ios_new_rounded
                                  : Icons.arrow_back,
                              color: AppColors.kBlack,
                            ),
                          ),
                          Text(
                            'Now Playing',
                            style: textTheme.headlineMedium!.copyWith(
                              fontSize: 20.sp,
                              color: AppColors.kBlack,
                            ),
                          ),
                          IconButton(
                            onPressed: () {},
                            icon: Icon(
                              Icons.more_vert_rounded,
                              color: AppColors.kBlack,
                            ),
                          ),
                        ],
                      ),
                      40.height,
                      SizedBox(
                        width: double.infinity,
                        height: 380,
                        child: Stack(
                          fit: StackFit.expand,

                          children: [
                            Container(
                              clipBehavior: Clip.hardEdge,
                              decoration: ShapeDecoration(
                                shape: SmoothRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  smoothness: 1,
                                ),
                              ),
                              child: Image.asset(
                                'assets/images/dummy_image_1.png',
                                fit: BoxFit.cover,
                              ),
                            ),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    AppUtils.showAppBottomSheet(
                                      context: context,
                                      child: UploadImageModal(),
                                    );
                                  },
                                  child: Container(
                                    height: 39,
                                    width: 39,
                                    margin: EdgeInsets.all(15),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: AppColors.kWhite,
                                    ),
                                    padding: EdgeInsets.all(10),
                                    child: SvgPicture.asset(
                                      AppAssets.addPhotoIcon,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      40.height,
                      Text(
                        'Chances Of Rain',
                        style: textTheme.headlineMedium!.copyWith(
                          fontSize: 20.sp,
                          color: AppColors.kWhite,
                        ),
                      ),
                      Text(
                        'Summer theme',
                        style: textTheme.labelMedium!.copyWith(
                          color: AppColors.kWhite,
                        ),
                      ),
                      20.height,
                      Row(
                        children: [
                          SvgPicture.asset(AppAssets.shuffleIcon),
                          Spacer(),
                          SvgPicture.asset(AppAssets.skipPrevious),
                          30.width,
                          GestureDetector(
                            onTap: () {
                              HapticFeedback.lightImpact();
                              controller.toggleAudioPlayPause();
                            },
                            child: Container(
                              height: 66,
                              width: 66,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.kWhite,
                              ),
                              alignment: Alignment.center,
                              child: AnimatedIcon(
                                icon: AnimatedIcons.play_pause,
                                color: AppColors.kBlack,
                                size: 40,
                                progress: controller.animationController,
                              ),
                            ),
                          ),
                          30.width,
                          SvgPicture.asset(AppAssets.skipForward),
                          Spacer(),
                          GestureDetector(
                            onTap: controller.toggleLoop,
                            child: SvgPicture.asset(
                              AppAssets.loopIcon,
                              color: controller.isLooping
                                  ? Colors.greenAccent
                                  : AppColors.kWhite,
                            ),
                          ),
                        ],
                      ),
                      20.height,
                      SliderTheme(
                        data: SliderTheme.of(context).copyWith(
                          thumbShape: const InvisibleSliderThumbShape(
                            enabledThumbRadius: 8.0,
                          ),
                        ),
                        child: Slider(
                          value: (controller.totalDuration.inMilliseconds == 0)
                              ? 0
                              : controller.currentPosition.inMilliseconds /
                                    controller.totalDuration.inMilliseconds,
                          onChanged: (v) => controller.seekTo(v),
                          activeColor: AppColors.kWhite,
                          inactiveColor: AppColors.kWhite.withValues(alpha: 0.2),
                          padding: EdgeInsets.zero,
                          allowedInteraction: SliderInteraction.tapAndSlide,
                        ),
                      ),
                      10.height,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            controller.formatTime(controller.currentPosition),
                            style: textTheme.labelMedium!.copyWith(
                              color: AppColors.kWhite,
                            ),
                          ),
                          Text(
                            controller.formatTime(
                              controller.totalDuration -
                                  controller.currentPosition,
                            ),
                            style: textTheme.labelMedium!.copyWith(
                              color: AppColors.kWhite,
                            ),
                          ),
                        ],
                      ),
                      20.height,
                      Row(
                        children: [
                          actionButton(
                            title: 'Share',
                            icon: AppAssets.shareIcon,
                            onTap: () {
                              AppToaster.showToast(
                                'ALPHA BUILD',
                                subTitle:
                                    'Alpha build don\'t include functionality',
                                type: ToastificationType.info,
                              );
                            },
                          ),
                          10.width,
                          actionButton(
                            title: 'Add to favorite',
                            icon: AppAssets.favoriteIcon,
                            onTap: () {
                              AppToaster.showToast(
                                'ALPHA BUILD',
                                subTitle:
                                    'Alpha build don\'t include functionality',
                                type: ToastificationType.info,
                              );
                            },
                          ),
                          10.width,
                          actionButton(
                            title: 'Save',
                            icon: AppAssets.saveIcon,
                            onTap: () {
                              AppToaster.showToast(
                                'ALPHA BUILD',
                                subTitle:
                                    'Alpha build don\'t include functionality',
                                type: ToastificationType.info,
                              );
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget actionButton({
    required String title,
    required String icon,
    required VoidCallback onTap,
  }) {
    return Builder(
      builder: (context) {
        TextTheme textTheme = Theme.of(context).textTheme;
        return GestureDetector(
          onTap: () {
            HapticFeedback.lightImpact();
            onTap.call();
          },
          child: Container(
            padding: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
            decoration: ShapeDecoration(
              shape: SmoothRectangleBorder(
                borderRadius: BorderRadius.circular(10),
                smoothness: 1,
              ),
              color: AppColors.kWhite.withValues(alpha: 0.2),
            ),
            child: Row(
              children: [
                SvgPicture.asset(icon),
                5.width,
                Text(
                  title,
                  style: textTheme.labelMedium!.copyWith(
                    color: AppColors.kWhite,
                    fontSize: 10.sp,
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
