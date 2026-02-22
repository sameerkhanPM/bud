import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:key_change_entertainment/config/theme/app_colors.dart';
import 'package:key_change_entertainment/core/components/primary_animated_list.dart';
import 'package:key_change_entertainment/core/components/smooth_corner/smooth_rectangle_border.dart';
import 'package:key_change_entertainment/core/constants/app_assets.dart';
import 'package:key_change_entertainment/core/constants/constants.dart';
import 'package:key_change_entertainment/core/extensions/sizedbox_extension.dart';
import 'package:key_change_entertainment/core/managers/cache_manager.dart';
import 'package:key_change_entertainment/core/managers/theme_manager.dart';
import 'package:key_change_entertainment/modules/music_player/models/music/music_model.dart';
import 'package:key_change_entertainment/modules/music_player/models/music_player/music_player_model.dart';
import 'package:key_change_entertainment/modules/music_player/presentation/views/music_player.dart';
import 'package:key_change_entertainment/modules/home/presentation/widgets/theme_mode_switch.dart';

class HomeView extends StatefulWidget {
  const HomeView.builder(
    BuildContext context,
    GoRouterState state, {
    super.key,
  });

  static final String name = 'home';
  static final String path = '/home';

  static const List<MusicModel> _browseByMood = [
    MusicModel(
      audioPath: 'music/snow_daze.wav',
      source: AudioSource.asset,
      name: 'Forest Raining',
      image: 'assets/images/dummy_image_1.png',
    ),
    MusicModel(
      audioPath: 'music/snow_daze.wav',
      source: AudioSource.asset,
      name: 'Rainy Window',
      image: 'assets/images/dummy_image_2.png',
    ),
    MusicModel(
      audioPath: 'music/curiosity.wav',
      source: AudioSource.asset,
      name: 'Seaside Sunset',
      image: 'assets/images/dummy_image_3.png',
    ),
    MusicModel(
      audioPath: 'music/austin\'s_revenge.wav',
      source: AudioSource.asset,
      name: 'Peaceful Forest',
      image: 'assets/images/dummy_image_4.png',
    ),
    MusicModel(
      audioPath: 'music/ladybird.wav',
      source: AudioSource.asset,
      name: 'Morning Meadow',
      image: 'assets/images/dummy_image_4.png',
    ),
  ];

  static const List<MusicModel> _recommendations = [
    MusicModel(
      audioPath: 'music/snow_daze.wav',
      source: AudioSource.asset,
      name: 'Chances Of Rain',
      image: 'assets/images/dummy_image_1.png',
    ),
    MusicModel(
      audioPath: 'music/snow_daze.wav',
      source: AudioSource.asset,
      name: 'Snow Daze',
      image: 'assets/images/dummy_image_2.png',
    ),
    MusicModel(
      audioPath: 'music/curiosity.wav',
      source: AudioSource.asset,
      name: 'Curiosity',
      image: 'assets/images/dummy_image_3.png',
    ),
    MusicModel(
      audioPath: 'music/austin\'s_revenge.wav',
      source: AudioSource.asset,
      name: 'Astro\'s Dream',
      image: 'assets/images/dummy_image_4.png',
    ),
    MusicModel(
      audioPath: 'music/ladybird.wav',
      source: AudioSource.asset,
      name: 'Ladybird',
      image: 'assets/images/dummy_image_4.png',
    ),
  ];

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final ValueNotifier<String> _fullName = ValueNotifier('');
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      String? name = await CacheManager.instance.getData(AppConstants.username);
      _fullName.value = name ?? 'User';
    });
  }

  @override
  Widget build(BuildContext context) {
    ColorScheme colorScheme = Theme.of(context).colorScheme;
    TextTheme textTheme = Theme.of(context).textTheme;
    bool isDarkMode = Get.find<ThemeManager>().isDarkMode;

    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 20),
        child: PrimaryAnimatedList(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: ValueListenableBuilder(
                    valueListenable: _fullName,
                    builder: (context, value, child) {
                      return Text(
                        'Good Evening, $value 👋',
                        style: textTheme.headlineMedium!.copyWith(
                          fontSize: 16.sp,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      );
                    },
                  ),
                ),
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
            GestureDetector(
              onTap: () {
                HapticFeedback.lightImpact();
                context.pushNamed(
                  MusicPlayer.name,
                  extra: MusicPlayerModel(
                    musicList: [
                      MusicModel(
                        audioPath: 'music/snow_daze.wav',
                        source: AudioSource.asset,
                        subTitle: 'Soothing piano under gentle crackle sounds.',
                        name: 'Warm Winter Glow',
                        image: 'assets/images/dummy_image_1.png',
                      ),
                    ],
                    currentIndex: 0,
                  ),
                );
              },
              child: SizedBox(
                width: double.infinity,
                height: 268,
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
                                'Warm Winter Glow',
                                style: textTheme.headlineMedium!.copyWith(
                                  fontSize: 16.sp,
                                  color: AppColors.kWhite,
                                ),
                              ),
                              Text(
                                'Soothing piano under gentle crackle sounds.',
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
            ),
            20.height,
            Text(
              'Browse by Mood',
              style: textTheme.headlineMedium!.copyWith(fontSize: 14.sp),
            ),
            15.height,
            SizedBox(
              height: 130,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: HomeView._browseByMood.map((e) {
                  int index = HomeView._browseByMood.indexOf(e);
                  return Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: GestureDetector(
                      onTap: () {
                        HapticFeedback.lightImpact();
                        context.pushNamed(
                          MusicPlayer.name,
                          extra: MusicPlayerModel(
                            musicList: HomeView._browseByMood,
                            currentIndex: index,
                          ),
                        );
                      },
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            height: 100,
                            width: 100,
                            clipBehavior: Clip.hardEdge,
                            decoration: ShapeDecoration(
                              shape: SmoothRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                                smoothness: 1,
                              ),
                            ),
                            child: Image.asset(e.image, fit: BoxFit.cover),
                          ),
                          10.height,
                          Text(
                            e.name,
                            style: textTheme.labelMedium!.copyWith(
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            20.height,
            Text(
              'Recommended for Bella',
              style: textTheme.headlineMedium!.copyWith(fontSize: 14.sp),
            ),
            15.height,
            ListView.builder(
              shrinkWrap: true,
              itemCount: HomeView._recommendations.length,
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    HapticFeedback.lightImpact();
                    context.pushNamed(
                      MusicPlayer.name,
                      extra: MusicPlayerModel(
                        musicList: HomeView._recommendations,
                        currentIndex: index,
                      ),
                    );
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
                        Container(
                          height: 46,
                          width: 46,
                          clipBehavior: Clip.hardEdge,
                          decoration: ShapeDecoration(
                            shape: SmoothRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                              smoothness: 1,
                            ),
                          ),
                          child: Image.asset(
                            HomeView._recommendations[index].image,
                            fit: BoxFit.cover,
                          ),
                        ),
                        10.width,
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              HomeView._recommendations[index].name,
                              style: textTheme.headlineMedium!.copyWith(
                                fontSize: 12.sp,
                              ),
                            ),
                            3.height,
                            Text(
                              'Summer theme  2:45',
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
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
