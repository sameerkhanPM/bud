import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:key_change_entertainment/config/theme/app_colors.dart';
import 'package:key_change_entertainment/core/components/app_bar.dart';
import 'package:key_change_entertainment/core/components/primary_animated_list.dart';
import 'package:key_change_entertainment/core/components/smooth_corner/smooth_rectangle_border.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:key_change_entertainment/core/components/track_image.dart';
import 'package:key_change_entertainment/core/constants/constants.dart';
import 'package:key_change_entertainment/core/extensions/sizedbox_extension.dart';
import 'package:key_change_entertainment/core/managers/cache_manager.dart';
import 'package:key_change_entertainment/core/managers/theme_manager.dart';
import 'package:key_change_entertainment/core/services/music_service.dart';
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

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final ValueNotifier<String> _fullName = ValueNotifier('');
  final TextEditingController _searchController = TextEditingController();
  final ValueNotifier<String> _searchQuery = ValueNotifier('');

  List<MusicModel> _browseByMood = [];
  List<MusicModel> _recommendations = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      String? name = await CacheManager.instance.getData(AppConstants.username);
      _fullName.value = '${_getGreeting()} ${name ?? 'User'} 👋';
    });
    _fetchTracks();
  }

  Future<void> _fetchTracks() async {
    try {
      final tracks = await MusicService.instance.fetchFullTracks();
      if (mounted) {
        setState(() {
          _browseByMood = tracks;
          _recommendations = tracks;
          _isLoading = false;
        });
        // Pre-warm cover image cache so album art appears instantly
        for (final track in tracks) {
          if (track.image.startsWith('http')) {
            precacheImage(CachedNetworkImageProvider(track.image), context);
          }
        }
      }
    } catch (_) {
      if (mounted) setState(() => _isLoading = false);
    }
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
            if (_isLoading)
              SizedBox(
                height: 268,
                child: Center(child: CircularProgressIndicator()),
              )
            else if (_browseByMood.isNotEmpty)
            GestureDetector(
              onTap: () {
                HapticFeedback.lightImpact();
                context.pushNamed(
                  MusicPlayer.name,
                  extra: MusicPlayerModel(
                    musicList: _browseByMood,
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
                      child: TrackImage(
                        image: _browseByMood.first.image,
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
                                _browseByMood.first.name,
                                style: textTheme.headlineMedium!.copyWith(
                                  fontSize: 16.sp,
                                  color: AppColors.kWhite,
                                ),
                              ),
                              if (_browseByMood.first.subTitle != null)
                                Text(
                                  _browseByMood.first.subTitle!,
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
                final filtered = _browseByMood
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
                      int originalIndex = _browseByMood.indexOf(e);
                      return Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: GestureDetector(
                          onTap: () {
                            HapticFeedback.lightImpact();
                            context.pushNamed(
                              MusicPlayer.name,
                              extra: MusicPlayerModel(
                                musicList: _browseByMood,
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
                                child: TrackImage(image: e.image, fit: BoxFit.cover),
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
                final filtered = _recommendations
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
                    int originalIndex = _recommendations.indexOf(item);
                    return GestureDetector(
                      onTap: () {
                        HapticFeedback.lightImpact();
                        context.pushNamed(
                          MusicPlayer.name,
                          extra: MusicPlayerModel(
                            musicList: _recommendations,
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
                              child: TrackImage(image: item.image, fit: BoxFit.cover),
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
                                  '--:--',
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
