import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:key_change_entertainment/config/theme/app_colors.dart';
import 'package:key_change_entertainment/core/components/primary_animated_list.dart';
import 'package:key_change_entertainment/core/components/smooth_corner/smooth_rectangle_border.dart';
import 'package:key_change_entertainment/core/components/track_image.dart';
import 'package:key_change_entertainment/core/extensions/sizedbox_extension.dart';
import 'package:key_change_entertainment/core/managers/theme_manager.dart';
import 'package:key_change_entertainment/core/services/music_service.dart';
import 'package:key_change_entertainment/modules/auth/presentation/widgets/bg_widget.dart';
import 'package:key_change_entertainment/modules/home/presentation/widgets/theme_mode_switch.dart';
import 'package:key_change_entertainment/modules/music_player/controllers/music_player_controller.dart';
import 'package:key_change_entertainment/modules/music_player/models/music/music_model.dart';
import 'package:key_change_entertainment/modules/music_player/models/music_player/music_player_model.dart';
import 'package:key_change_entertainment/modules/music_player/presentation/views/music_player.dart';

class DemoSongsView extends StatefulWidget {
  static const String path = 'demo-songs';
  static const String name = 'demo-songs';
  const DemoSongsView.builder(
    BuildContext context,
    GoRouterState state, {
    super.key,
  });

  @override
  State<DemoSongsView> createState() => _DemoSongsViewState();
}

class _DemoSongsViewState extends State<DemoSongsView> {
  List<MusicModel> _songs = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchDemoSongs();
  }

  Future<void> _fetchDemoSongs() async {
    try {
      final songs = await MusicService.instance.fetchDemoTracks();
      if (mounted) setState(() { _songs = songs; _isLoading = false; });
    } catch (_) {
      if (mounted) setState(() { _isLoading = false; });
    }
  }

  @override
  Widget build(BuildContext context) {
    ColorScheme colorScheme = Theme.of(context).colorScheme;
    TextTheme textTheme = Theme.of(context).textTheme;
    bool isDarkMode = Get.find<ThemeManager>().isDarkMode;
    return Scaffold(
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
                    IconButton(
                      onPressed: context.pop,
                      icon: Icon(
                        Platform.isIOS
                            ? Icons.arrow_back_ios_new_rounded
                            : Icons.arrow_back,
                        color: colorScheme.onSurface,
                      ),
                    ),
                    Text(
                      'Demo Songs',
                      style: textTheme.headlineMedium!.copyWith(
                        fontSize: 20.sp,
                      ),
                    ),
                    Spacer(),
                    ThemeModeSwitch(),
                  ],
                ),
                10.height,
                Text(
                  'Here are some of the songs that you can enjoy',
                  style: textTheme.headlineMedium!.copyWith(fontSize: 14.sp),
                ),
                15.height,
                if (_isLoading)
                  Center(child: CircularProgressIndicator())
                else if (_songs.isEmpty)
                  Center(
                    child: Text(
                      'No demo songs available',
                      style: textTheme.labelMedium,
                    ),
                  )
                else
                  ListView.builder(
                    shrinkWrap: true,
                    itemCount: _songs.length,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          HapticFeedback.lightImpact();
                          context.pushNamed(
                            MusicPlayer.name,
                            extra: MusicPlayerModel(
                              musicList: _songs,
                              currentIndex: index,
                            ),
                          ).then((_) => Get.find<MusicPlayerController>().stopAndClosePlayer());
                        },
                        child: Container(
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
                              Hero(
                                tag: _songs[index].name,
                                child: Container(
                                  height: 46,
                                  width: 46,
                                  clipBehavior: Clip.hardEdge,
                                  decoration: ShapeDecoration(
                                    color: colorScheme.primary,
                                    shape: SmoothRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                      smoothness: 1,
                                    ),
                                  ),
                                  child: TrackImage(
                                    image: _songs[index].image,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              10.width,
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    _songs[index].name,
                                    style: textTheme.headlineMedium!.copyWith(
                                      fontSize: 12.sp,
                                    ),
                                  ),
                                  3.height,
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.paid_rounded,
                                        color: colorScheme.primary,
                                        size: 16.sp,
                                      ),
                                      3.width,
                                      Text(
                                        'Premium',
                                        style: textTheme.labelMedium!.copyWith(
                                          fontSize: 10.sp,
                                          fontWeight: FontWeight.bold,
                                          color: colorScheme.primary,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              Spacer(),
                              IconButton(
                                onPressed: () {
                                  HapticFeedback.lightImpact();
                                  context.pushNamed(
                                    MusicPlayer.name,
                                    extra: MusicPlayerModel(
                                      musicList: _songs,
                                      currentIndex: index,
                                    ),
                                  ).then((_) => Get.find<MusicPlayerController>().stopAndClosePlayer());
                                },
                                icon: Icon(
                                  Icons.play_arrow_rounded,
                                  color: colorScheme.onSurface,
                                ),
                              ),
                            ],
                          ),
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
