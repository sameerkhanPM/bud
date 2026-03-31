import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:key_change_entertainment/config/theme/app_colors.dart';
import 'package:key_change_entertainment/core/components/app_bar.dart';
import 'package:key_change_entertainment/core/components/primary_animated_list.dart';
import 'package:key_change_entertainment/core/components/smooth_corner/smooth_rectangle_border.dart';
import 'package:key_change_entertainment/core/constants/constants.dart';
import 'package:key_change_entertainment/core/extensions/sizedbox_extension.dart';
import 'package:key_change_entertainment/core/managers/cache_manager.dart';
import 'package:key_change_entertainment/core/managers/theme_manager.dart';
import 'package:key_change_entertainment/modules/music_player/models/music/music_model.dart';
import 'package:key_change_entertainment/modules/music_player/models/music_player/music_player_model.dart';
import 'package:key_change_entertainment/modules/music_player/presentation/views/music_player.dart';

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
      audioPath: 'Song + Cover/Chance of Rain/Chance Of Rain .wav',
      source: AudioSource.asset,
      name: 'Summer Raining',
      image: 'assets/Song + Cover/Chance of Rain/final cover for chance of rain .png',
    ),
    MusicModel(
      audioPath: 'Song + Cover/Snow Daze/Snow Daze .wav',
      source: AudioSource.asset,
      name: 'Winter Snow',
      image: 'assets/Song + Cover/Snow Daze/final cover for snow daze.jpeg',
    ),
    MusicModel(
      audioPath: "Song + Cover/Astro's  Dream/Astro's Dream .wav",
      source: AudioSource.asset,
      name: 'Forest Raining',
      image: "assets/Song + Cover/Astro's  Dream/final cover for Astro's Dream .png",
    ),
    MusicModel(
      audioPath: 'Song + Cover/Curiosity/Curiosity .wav',
      source: AudioSource.asset,
      name: 'Seaside Sunset',
      image: 'assets/Song + Cover/Curiosity/final cover for Curiosity .png',
    ),
    MusicModel(
      audioPath: 'Song + Cover/Lady Bird/Lady Bird .wav',
      source: AudioSource.asset,
      name: 'Morning Meadow',
      image: 'assets/Song + Cover/Lady Bird/final cover for Lady Bird .jpeg',
    ),
    MusicModel(
      audioPath: "Song + Cover/Austin's Revenge/Austin's Revenge.wav",
      source: AudioSource.asset,
      name: 'Peaceful Forest',
      image: "assets/Song + Cover/Austin's Revenge/final cover for Austin's Revenge .png",
    ),
    MusicModel(
      audioPath: 'Song + Cover/Paint By Numbers/Paint By Numbers.wav',
      source: AudioSource.asset,
      name: 'Paint By Numbers',
      image: 'assets/Song + Cover/Paint By Numbers/Paint By Numbers.png',
    ),
  ];

  static const List<MusicModel> _recommendations = [
    MusicModel(
      audioPath: 'Song + Cover/Chance of Rain/Chance Of Rain .wav',
      source: AudioSource.asset,
      name: 'Chance of Rain',
      image: 'assets/Song + Cover/Chance of Rain/final cover for chance of rain .png',
    ),
    MusicModel(
      audioPath: 'Song + Cover/Snow Daze/Snow Daze .wav',
      source: AudioSource.asset,
      name: 'Snow Daze',
      image: 'assets/Song + Cover/Snow Daze/final cover for snow daze.jpeg',
    ),
    MusicModel(
      audioPath: "Song + Cover/Astro's  Dream/Astro's Dream .wav",
      source: AudioSource.asset,
      name: "Astro's Dream",
      image: "assets/Song + Cover/Astro's  Dream/final cover for Astro's Dream .png",
    ),
    MusicModel(
      audioPath: 'Song + Cover/Curiosity/Curiosity .wav',
      source: AudioSource.asset,
      name: 'Curiosity',
      image: 'assets/Song + Cover/Curiosity/final cover for Curiosity .png',
    ),
    MusicModel(
      audioPath: 'Song + Cover/Lady Bird/Lady Bird .wav',
      source: AudioSource.asset,
      name: 'Lady Bird',
      image: 'assets/Song + Cover/Lady Bird/final cover for Lady Bird .jpeg',
    ),
    MusicModel(
      audioPath: "Song + Cover/Austin's Revenge/Austin's Revenge.wav",
      source: AudioSource.asset,
      name: "Austin's Revenge",
      image: "assets/Song + Cover/Austin's Revenge/final cover for Austin's Revenge .png",
    ),
    MusicModel(
      audioPath: 'Song + Cover/Paint By Numbers/Paint By Numbers.wav',
      source: AudioSource.asset,
      name: 'Paint By Numbers',
      image: 'assets/Song + Cover/Paint By Numbers/Paint By Numbers.png',
    ),
  ];

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final ValueNotifier<String> _fullName = ValueNotifier('');
  final TextEditingController _searchController = TextEditingController();
  final ValueNotifier<String> _searchQuery = ValueNotifier('');
  final Map<String, Duration> _durations = {};

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      String? name = await CacheManager.instance.getData(AppConstants.username);
      _fullName.value = '${_getGreeting()} ${name ?? 'User'} 👋';
    });
    _loadDurations();
  }

  Future<void> _loadDurations() async {
    final uniquePaths = {
      ...HomeView._recommendations.map((e) => e.audioPath),
    };
    for (final path in uniquePaths) {
      final player = AudioPlayer();
      try {
        await player.setSourceAsset(path);
        final duration = await player.getDuration();
        if (duration != null && mounted) {
          setState(() => _durations[path] = duration);
        }
      } catch (_) {
      } finally {
        await player.dispose();
      }
    }
  }

  String _formatDuration(String audioPath) {
    final duration = _durations[audioPath];
    if (duration == null) return '--:--';
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  void dispose() {
    _fullName.dispose();
    _searchController.dispose();
    _searchQuery.dispose();
    super.dispose();
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour >= 5 && hour < 12) {
      return 'Good Morning';
    } else if (hour >= 12 && hour < 17) {
      return 'Good Afternoon';
    } else if (hour >= 17 && hour < 21) {
      return 'Good Evening';
    } else {
      return 'Good Night';
    }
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
            AppBarWidget(
              title: _fullName,
              textTheme: textTheme,
              colorScheme: colorScheme,
              searchController: _searchController,
              hintText: 'Search music...',
              onChanged: (value) {
                _searchQuery.value = value ?? '';
              },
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
                        audioPath: 'Song + Cover/Snow Daze/Snow Daze .wav',
                        source: AudioSource.asset,
                        subTitle: 'Soothing piano under gentle crackle sounds.',
                        name: 'Warm Winter Glow',
                        image: 'assets/Song + Cover/Snow Daze/final cover for snow daze.jpeg',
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
                        'assets/Song + Cover/Snow Daze/final cover for snow daze.jpeg',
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
            ValueListenableBuilder<String>(
              valueListenable: _searchQuery,
              builder: (context, query, _) {
                final filtered = HomeView._browseByMood
                    .where(
                      (e) => e.name.toLowerCase().contains(query.toLowerCase()),
                    )
                    .toList();
                if (filtered.isEmpty && query.isNotEmpty) {
                  return Padding(
                    padding: EdgeInsets.symmetric(vertical: 20),
                    child: Center(
                      child: Text(
                        'No mood results for "$query"',
                        style: textTheme.labelMedium!.copyWith(
                          fontWeight: FontWeight.normal,
                          color: colorScheme.onSurface.withValues(alpha: 0.5),
                        ),
                      ),
                    ),
                  );
                }
                return SizedBox(
                  height: 130,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: filtered.map((e) {
                      int originalIndex = HomeView._browseByMood.indexOf(e);
                      return Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: GestureDetector(
                          onTap: () {
                            HapticFeedback.lightImpact();
                            context.pushNamed(
                              MusicPlayer.name,
                              extra: MusicPlayerModel(
                                musicList: HomeView._browseByMood,
                                currentIndex: originalIndex,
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
                );
              },
            ),
            20.height,
            Text(
              'Recommended for you',
              style: textTheme.headlineMedium!.copyWith(fontSize: 14.sp),
            ),
            15.height,
            ValueListenableBuilder<String>(
              valueListenable: _searchQuery,
              builder: (context, query, _) {
                final filtered = HomeView._recommendations
                    .where(
                      (e) => e.name.toLowerCase().contains(query.toLowerCase()),
                    )
                    .toList();
                if (filtered.isEmpty && query.isNotEmpty) {
                  return Padding(
                    padding: EdgeInsets.symmetric(vertical: 20),
                    child: Center(
                      child: Text(
                        'No recommendations for "$query"',
                        style: textTheme.labelMedium!.copyWith(
                          fontWeight: FontWeight.normal,
                          color: colorScheme.onSurface.withValues(alpha: 0.5),
                        ),
                      ),
                    ),
                  );
                }
                return ListView.builder(
                  shrinkWrap: true,
                  itemCount: filtered.length,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    final item = filtered[index];
                    int originalIndex = HomeView._recommendations.indexOf(item);
                    return GestureDetector(
                      onTap: () {
                        HapticFeedback.lightImpact();
                        context.pushNamed(
                          MusicPlayer.name,
                          extra: MusicPlayerModel(
                            musicList: HomeView._recommendations,
                            currentIndex: originalIndex,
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
                              child: Image.asset(item.image, fit: BoxFit.cover),
                            ),
                            10.width,
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.name,
                                  style: textTheme.headlineMedium!.copyWith(
                                    fontSize: 12.sp,
                                  ),
                                ),
                                3.height,
                                Text(
                                  _formatDuration(item.audioPath),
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
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
