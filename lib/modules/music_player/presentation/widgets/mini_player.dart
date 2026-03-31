import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:key_change_entertainment/config/theme/app_colors.dart';
import 'package:key_change_entertainment/core/components/smooth_corner/smooth_rectangle_border.dart';
import 'package:key_change_entertainment/core/extensions/sizedbox_extension.dart';
import 'package:key_change_entertainment/core/components/track_image.dart';
import 'package:key_change_entertainment/modules/music_player/controllers/music_player_controller.dart';
import 'package:key_change_entertainment/modules/music_player/presentation/views/music_player.dart';

class MiniPlayer extends StatelessWidget {
  const MiniPlayer({super.key});

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;

    return GetBuilder<MusicPlayerController>(
      builder: (controller) {
        if (controller.currentMusic == null) {
          return const SizedBox.shrink();
        }

        return GestureDetector(
          onTap: () {
            if (controller.musicPlayer != null) {
              context.pushNamed(
                MusicPlayer.name,
                extra: controller.musicPlayer,
              );
            }
          },
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
            decoration: ShapeDecoration(
              color: AppColors.kBlack.withValues(alpha: 0.9),
              shape: SmoothRectangleBorder(
                borderRadius: BorderRadius.circular(10),
                smoothness: 1,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: TrackImage(
                        image: controller.currentMusic!.image,
                        height: 40.h,
                        width: 40.h,
                        fit: BoxFit.cover,
                      ),
                    ),
                    12.width,
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            controller.currentMusic!.name,
                            style: textTheme.bodyMedium!.copyWith(
                              color: AppColors.kWhite,
                              fontWeight: FontWeight.bold,
                              fontSize: 14.sp,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            "${controller.currentMusic!.subTitle ?? ''}${controller.currentMusic!.subTitle != null ? ' • ' : ''}${controller.formatTime(controller.currentPosition)} / ${controller.formatTime(controller.totalDuration)}",
                            style: textTheme.labelSmall!.copyWith(
                              color: AppColors.kWhite.withValues(alpha: 0.7),
                              fontSize: 11.sp,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          onPressed: controller.canGoPrevious()
                              ? controller.playPrevious
                              : null,
                          visualDensity: VisualDensity.compact,
                          icon: Icon(
                            Icons.skip_previous_rounded,
                            color: controller.canGoPrevious()
                                ? AppColors.kWhite
                                : AppColors.kWhite.withValues(alpha: 0.3),
                            size: 24,
                          ),
                        ),
                        IconButton(
                          onPressed: controller.toggleAudioPlayPause,
                          visualDensity: VisualDensity.compact,
                          icon: controller.isLoading
                              ? SizedBox(
                                  height: 18,
                                  width: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      AppColors.kWhite,
                                    ),
                                  ),
                                )
                              : Icon(
                                  controller.isPlaying
                                      ? Icons.pause_rounded
                                      : Icons.play_arrow_rounded,
                                  color: AppColors.kWhite,
                                  size: 28,
                                ),
                        ),
                        IconButton(
                          onPressed:
                              (controller.canGoNext() || controller.isShuffling)
                              ? controller.playNext
                              : null,
                          visualDensity: VisualDensity.compact,
                          icon: Icon(
                            Icons.skip_next_rounded,
                            color:
                                (controller.canGoNext() ||
                                    controller.isShuffling)
                                ? AppColors.kWhite
                                : AppColors.kWhite.withValues(alpha: 0.3),
                            size: 24,
                          ),
                        ),
                        IconButton(
                          onPressed: controller.stopAndClosePlayer,
                          visualDensity: VisualDensity.compact,
                          icon: Icon(
                            Icons.close_rounded,
                            color: AppColors.kWhite.withValues(alpha: 0.7),
                            size: 20,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                4.height,
                SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    trackHeight: 2,
                    thumbShape: const RoundSliderThumbShape(
                      enabledThumbRadius: 4,
                    ),
                    overlayShape: const RoundSliderOverlayShape(
                      overlayRadius: 10,
                    ),
                    activeTrackColor: AppColors.kWhite,
                    inactiveTrackColor: AppColors.kWhite.withValues(alpha: 0.2),
                    thumbColor: AppColors.kWhite,
                    padding: EdgeInsets.zero,
                  ),
                  child: Slider(
                    value: (controller.totalDuration.inMilliseconds == 0)
                        ? 0
                        : (controller.currentPosition.inMilliseconds /
                                  controller.totalDuration.inMilliseconds)
                              .clamp(0.0, 1.0),
                    onChanged: controller.isLoading
                        ? null
                        : (v) => controller.seekTo(v),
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
