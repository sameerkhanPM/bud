import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:key_change_entertainment/config/theme/app_colors.dart';
import 'package:key_change_entertainment/core/components/primary_animated_list.dart';
import 'package:key_change_entertainment/core/components/smooth_corner/smooth_rectangle_border.dart';
import 'package:key_change_entertainment/core/components/track_image.dart';
import 'package:key_change_entertainment/core/constants/app_assets.dart';
import 'package:key_change_entertainment/core/extensions/sizedbox_extension.dart';
import 'package:key_change_entertainment/modules/music_player/controllers/music_player_controller.dart';
import 'package:key_change_entertainment/modules/music_player/models/music_player/music_player_model.dart';

class InvisibleSliderThumbShape extends RoundSliderThumbShape {
  const InvisibleSliderThumbShape({super.enabledThumbRadius = 8.0});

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

class MusicPlayer extends StatefulWidget {
  const MusicPlayer.builder(
    BuildContext context,
    GoRouterState state, {
    super.key,
    required this.musicPlayer,
  });
  final MusicPlayerModel musicPlayer;
  static final String path = 'music-player';
  static final String name = 'music-player';

  @override
  State<MusicPlayer> createState() => _MusicPlayerState();
}

class _MusicPlayerState extends State<MusicPlayer> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Get.find<MusicPlayerController>().setPlaylist(widget.musicPlayer);
    });
  }

  @override
  Widget build(BuildContext context) {
    ColorScheme colorScheme = Theme.of(context).colorScheme;
    TextTheme textTheme = Theme.of(context).textTheme;

    return GetBuilder<MusicPlayerController>(
      builder: (controller) {
        if (controller.currentMusic == null) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        return Scaffold(
          body: Stack(
            children: [
              TrackImage(
                image: controller.currentMusic!.image,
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
                              color: AppColors.kTransparent,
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
                            Hero(
                              tag: controller.currentMusic!.audioPath,
                              child: Container(
                                clipBehavior: Clip.hardEdge,
                                decoration: ShapeDecoration(
                                  shape: SmoothRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                    smoothness: 1,
                                  ),
                                ),
                                child: TrackImage(
                                  image: controller.currentMusic!.image,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                // GestureDetector(
                                //   onTap: () {
                                //     AppUtils.showAppBottomSheet(
                                //       context: context,
                                //       child: UploadImageModal(),
                                //     );
                                //   },
                                //   child: Container(
                                //     height: 39,
                                //     width: 39,
                                //     margin: EdgeInsets.all(15),
                                //     decoration: BoxDecoration(
                                //       shape: BoxShape.circle,
                                //       color: AppColors.kWhite,
                                //     ),
                                //     padding: EdgeInsets.all(10),
                                //     child: SvgPicture.asset(
                                //       AppAssets.addPhotoIcon,
                                //     ),
                                //   ),
                                // ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      40.height,
                      Text(
                        controller.currentMusic!.name,
                        style: textTheme.headlineMedium!.copyWith(
                          fontSize: 20.sp,
                          color: AppColors.kWhite,
                        ),
                      ),
                      Text(
                        controller.currentMusic!.subTitle ??
                            controller.currentMusic!.name,
                        style: textTheme.labelMedium!.copyWith(
                          color: AppColors.kWhite,
                        ),
                      ),
                      20.height,
                      Row(
                        children: [
                          GestureDetector(
                            onTap: controller.toggleShuffle,
                            child: SvgPicture.asset(
                              AppAssets.shuffleIcon,
                              color: controller.isShuffling
                                  ? Colors.greenAccent
                                  : AppColors.kWhite,
                            ),
                          ),
                          Spacer(),
                          Opacity(
                            opacity:
                                (controller.canGoPrevious() &&
                                    !controller.isLoading)
                                ? 1.0
                                : 0.5,
                            child: AbsorbPointer(
                              absorbing:
                                  !controller.canGoPrevious() ||
                                  controller.isLoading,
                              child: GestureDetector(
                                onTap: () {
                                  if (controller.canGoPrevious() &&
                                      !controller.isLoading) {
                                    HapticFeedback.lightImpact();
                                    controller.playPrevious();
                                  }
                                },
                                child: SvgPicture.asset(AppAssets.skipPrevious),
                              ),
                            ),
                          ),
                          30.width,
                          GestureDetector(
                            onTap: () {
                              if (!controller.isLoading) {
                                HapticFeedback.lightImpact();
                                controller.toggleAudioPlayPause();
                              }
                            },
                            child: Container(
                              height: 66,
                              width: 66,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.kWhite,
                              ),
                              alignment: Alignment.center,
                              child: controller.isLoading
                                  ? SizedBox(
                                      width: 24,
                                      height: 24,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2.5,
                                        valueColor:
                                            AlwaysStoppedAnimation<Color>(
                                              AppColors.kBlack,
                                            ),
                                      ),
                                    )
                                  : AnimatedIcon(
                                      icon: AnimatedIcons.play_pause,
                                      color: AppColors.kBlack,
                                      size: 40,
                                      progress: controller.animationController,
                                    ),
                            ),
                          ),
                          30.width,
                          Opacity(
                            opacity:
                                (controller.canGoNext() &&
                                    !controller.isLoading)
                                ? 1.0
                                : 0.5,
                            child: AbsorbPointer(
                              absorbing:
                                  !controller.canGoNext() ||
                                  controller.isLoading,
                              child: GestureDetector(
                                onTap: () {
                                  if (controller.canGoNext() &&
                                      !controller.isLoading) {
                                    HapticFeedback.lightImpact();
                                    controller.playNext();
                                  }
                                },
                                child: SvgPicture.asset(AppAssets.skipForward),
                              ),
                            ),
                          ),
                          Spacer(),
                          Opacity(
                            opacity: controller.isLoading ? 0.5 : 1.0,
                            child: AbsorbPointer(
                              absorbing: controller.isLoading,
                              child: GestureDetector(
                                onTap: controller.isLoading
                                    ? null
                                    : controller.toggleLoop,
                                child: SvgPicture.asset(
                                  AppAssets.loopIcon,
                                  color: controller.isLooping
                                      ? Colors.greenAccent
                                      : AppColors.kWhite,
                                ),
                              ),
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
                          onChanged: controller.isLoading
                              ? null
                              : (v) => controller.seekTo(v),
                          activeColor: AppColors.kWhite,
                          inactiveColor: AppColors.kWhite.withValues(
                            alpha: 0.2,
                          ),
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
                          controller.isLoading
                              ? SizedBox(
                                  width: 16,
                                  height: 16,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      AppColors.kWhite,
                                    ),
                                  ),
                                )
                              : Text(
                                  controller.formatTime(
                                    controller.remainingTime,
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
                          // actionButton(
                          //   title: 'Share',
                          //   icon: AppAssets.shareIcon,
                          //   onTap: () {
                          //     AppToaster.showToast(
                          //       'ALPHA BUILD',
                          //       subTitle:
                          //           'Alpha build don\'t include functionality',
                          //       type: ToastificationType.info,
                          //     );
                          //   },
                          // ),
                          // 10.width,
                          // actionButton(
                          //   title: 'Add to favorite',
                          //   icon: AppAssets.favoriteIcon,
                          //   onTap: () {
                          //     AppToaster.showToast(
                          //       'ALPHA BUILD',
                          //       subTitle:
                          //           'Alpha build don\'t include functionality',
                          //       type: ToastificationType.info,
                          //     );
                          //   },
                          // ),
                          // 10.width,
                          // actionButton(
                          //   title: 'Save',
                          //   icon: AppAssets.saveIcon,
                          //   onTap: () {
                          //     AppToaster.showToast(
                          //       'ALPHA BUILD',
                          //       subTitle:
                          //           'Alpha build don\'t include functionality',
                          //       type: ToastificationType.info,
                          //     );
                          //   },
                          // ),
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
