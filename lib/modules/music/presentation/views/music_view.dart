import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:key_change_entertainment/config/theme/app_colors.dart';
import 'package:key_change_entertainment/core/components/primary_animated_list.dart';
import 'package:key_change_entertainment/core/components/smooth_corner/smooth_rectangle_border.dart';
import 'package:key_change_entertainment/core/constants/app_assets.dart';
import 'package:key_change_entertainment/core/extensions/sizedbox_extension.dart';
import 'package:key_change_entertainment/core/managers/theme_manager.dart';
import 'package:key_change_entertainment/modules/auth/presentation/widgets/bg_widget.dart';
import 'package:key_change_entertainment/modules/home/presentation/widgets/theme_mode_switch.dart';

class MusicView extends StatelessWidget {
  const MusicView.builder(
    BuildContext context,
    GoRouterState state, {
    super.key,
  });

  static final String name = 'music';
  static final String path = '/music';
  static const List<String> _songs = [
    'Favorites',
    'Electro Dreams',
    'Crimson Cloud',
  ];
  @override
  Widget build(BuildContext context) {
    ColorScheme colorScheme = Theme.of(context).colorScheme;
    TextTheme textTheme = Theme.of(context).textTheme;
    bool isDarkMode = Get.find<ThemeManager>().isDarkMode;
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        label: Text(
          'New Playlist',
          style: textTheme.labelMedium!.copyWith(
            fontWeight: FontWeight.bold,
            color: colorScheme.onPrimary,
          ),
        ),
        elevation: 0,
        icon: Icon(Icons.add, color: colorScheme.onPrimary),
      ),
      body: BgWidget(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 15, vertical: 20),
            child: PrimaryAnimatedList(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      'Playlists',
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
                Text(
                  'Today\'s Featured Theme',
                  style: textTheme.headlineMedium!.copyWith(fontSize: 14.sp),
                ),
                15.height,
                SizedBox(
                  width: double.infinity,
                  height: 196,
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
                          'assets/images/sunset_image.png',
                          fit: BoxFit.cover,
                        ),
                      ),
                      Container(
                        width: double.infinity,
                        height: 268,
                        decoration: ShapeDecoration(
                          shape: SmoothRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                            smoothness: 1,
                          ),
                          gradient: LinearGradient(
                            colors: [
                              AppColors.kBlack.withValues(alpha: 0.5),
                              AppColors.kBlack.withValues(alpha: 0.0),
                            ],
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.end,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'Seaside Sunset',
                                  style: textTheme.headlineMedium!.copyWith(
                                    fontSize: 16.sp,
                                    color: AppColors.kWhite,
                                  ),
                                ),
                                Text(
                                  'Warm ocean waves & evening piano.',
                                  style: textTheme.labelMedium!.copyWith(
                                    fontWeight: FontWeight.normal,
                                    color: AppColors.kWhite,
                                  ),
                                ),
                              ],
                            ),
                            Spacer(),
                            Container(
                              height: 46,
                              width: 46,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: colorScheme.primary,
                              ),
                              child: Icon(
                                Icons.play_arrow_rounded,
                                color: colorScheme.onPrimary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                20.height,
                ListView.builder(
                  shrinkWrap: true,
                  itemCount: _songs.length,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return Container(
                      margin: EdgeInsets.only(bottom: 10),
                      padding: EdgeInsets.all(6),
                      decoration: ShapeDecoration(
                        shape: SmoothRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                          smoothness: 1,
                        ),
                        shadows: [
                          BoxShadow(
                            offset: Offset(0, 39),
                            color: AppColors.kBlack.withValues(alpha: 0.1),
                            blurRadius: 148.4,
                          ),
                        ],
                        color: isDarkMode
                            ? colorScheme.onSurface.withValues(alpha: 0.07)
                            : colorScheme.surface,
                      ),
                      child: Row(
                        children: [
                          Container(
                            height: 46,
                            width: 46,
                            clipBehavior: Clip.hardEdge,
                            decoration: ShapeDecoration(
                              color: index == 0 ? colorScheme.primary : null,
                              shape: SmoothRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                                smoothness: 1,
                              ),
                            ),
                            child: index == 0
                                ? Icon(
                                    Icons.favorite_outline_rounded,
                                    color: colorScheme.onPrimary,
                                  )
                                : Image.asset(
                                    'assets/images/dummy_image_${index + 1}.png',
                                    fit: BoxFit.cover,
                                  ),
                          ),
                          10.width,
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _songs[index],
                                style: textTheme.headlineMedium!.copyWith(
                                  fontSize: 12.sp,
                                ),
                              ),
                              3.height,
                              if (index == 0)
                                Row(
                                  children: [
                                    SvgPicture.asset(
                                      AppAssets.pinIcon,
                                      height: 15,
                                    ),
                                    3.width,
                                    Text(
                                      'Auto playlist',
                                      style: textTheme.labelMedium!.copyWith(
                                        fontSize: 10.sp,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ],
                                )
                              else
                                Text(
                                  '${(index + 1) * Random().nextInt(10)} Tracks',
                                  style: textTheme.labelMedium!.copyWith(
                                    fontSize: 10.sp,
                                    fontWeight: FontWeight.normal,
                                  ),
                                ),
                            ],
                          ),
                          Spacer(),
                          IconButton(
                            onPressed: () {},
                            icon: Icon(
                              Icons.more_vert_rounded,
                              color: colorScheme.onSurface,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
