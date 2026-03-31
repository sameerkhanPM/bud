import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:key_change_entertainment/config/theme/app_colors.dart';
import 'package:key_change_entertainment/core/components/app_bar.dart';
import 'package:key_change_entertainment/core/components/primary_animated_list.dart';
import 'package:key_change_entertainment/core/components/smooth_corner/smooth_rectangle_border.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:key_change_entertainment/core/components/track_image.dart';
import 'package:key_change_entertainment/core/constants/app_assets.dart';
import 'package:key_change_entertainment/core/extensions/sizedbox_extension.dart';
import 'package:key_change_entertainment/core/managers/theme_manager.dart';
import 'package:key_change_entertainment/modules/auth/presentation/widgets/bg_widget.dart';
import 'package:key_change_entertainment/modules/music/controllers/music_controller.dart';
import 'package:key_change_entertainment/modules/music_player/models/music/music_model.dart';
import 'package:key_change_entertainment/modules/music_player/models/music_player/music_player_model.dart';
import 'package:key_change_entertainment/modules/music_player/presentation/views/music_player.dart';
import 'package:key_change_entertainment/modules/music/presentation/views/playlist_detail_view.dart';

class MusicView extends StatefulWidget {
  const MusicView.builder(
    BuildContext context,
    GoRouterState state, {
    super.key,
  });

  static final String name = 'music';
  static final String path = '/music';

  @override
  State<MusicView> createState() => _MusicViewState();
}

class _MusicViewState extends State<MusicView> {
  final TextEditingController _searchController = TextEditingController();
  final ValueNotifier<String> _searchQuery = ValueNotifier('');
  bool _coversPrewarmed = false;

  void _prewarmCovers(List songs) {
    for (final song in songs) {
      final image = song.image as String? ?? '';
      if (image.startsWith('http')) {
        precacheImage(CachedNetworkImageProvider(image), context);
      }
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchQuery.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ColorScheme colorScheme = Theme.of(context).colorScheme;
    TextTheme textTheme = Theme.of(context).textTheme;
    bool isDarkMode = Get.find<ThemeManager>().isDarkMode;
    return GetBuilder(
      init: MusicController(),
      builder: (controller) {
        if (!_coversPrewarmed && controller.availableSongs.isNotEmpty) {
          _coversPrewarmed = true;
          WidgetsBinding.instance.addPostFrameCallback(
            (_) => _prewarmCovers(controller.availableSongs),
          );
        }
        return Scaffold(
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () {
              final TextEditingController textController =
                  TextEditingController();
              showDialog(
                context: context,
                builder: (context) {
                  return AlertDialog(
                    title: Text('New Playlist'),
                    content: TextField(
                      controller: textController,
                      decoration: InputDecoration(hintText: 'Playlist Name'),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: Text('Cancel'),
                      ),
                      TextButton(
                        onPressed: () {
                          if (textController.text.isNotEmpty) {
                            controller.createNewPlaylist(textController.text);
                            Navigator.pop(context);
                            context.pushNamed(
                              PlaylistDetailView.name,
                              pathParameters: {
                                'index': (controller.playlists.length - 1)
                                    .toString(),
                              },
                            );
                          }
                        },
                        child: Text('Create'),
                      ),
                    ],
                  );
                },
              );
            },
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
                    AppBarWidget(
                      title: ValueNotifier('Playlists'),
                      textTheme: textTheme,
                      colorScheme: colorScheme,
                      searchController: _searchController,
                      hintText: 'Search playlists...',
                      onChanged: (value) {
                        _searchQuery.value = value ?? '';
                      },
                    ),
                    20.height,
                    Text(
                      'Today\'s Featured Theme',
                      style: textTheme.headlineMedium!.copyWith(
                        fontSize: 14.sp,
                      ),
                    ),
                    15.height,
                    if (controller.availableSongs.isNotEmpty)
                    GestureDetector(
                      onTap: () {
                        HapticFeedback.lightImpact();
                        context.pushNamed(
                          MusicPlayer.name,
                          extra: MusicPlayerModel(
                            musicList: controller.availableSongs,
                            currentIndex: 0,
                          ),
                        );
                      },
                      child: SizedBox(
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
                              child: TrackImage(
                                image: controller.availableSongs.first.image,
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
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        controller.availableSongs.first.name,
                                        style: textTheme.headlineMedium!
                                            .copyWith(
                                              fontSize: 16.sp,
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
                    ValueListenableBuilder<String>(
                      valueListenable: _searchQuery,
                      builder: (context, query, _) {
                        final allPlaylists = controller.playlists;
                        final filtered = query.isEmpty
                            ? allPlaylists
                            : allPlaylists
                                  .where(
                                    (p) => (p['title'] as String)
                                        .toLowerCase()
                                        .contains(query.toLowerCase()),
                                  )
                                  .toList();
                        if (filtered.isEmpty && query.isNotEmpty) {
                          return Padding(
                            padding: EdgeInsets.symmetric(vertical: 20),
                            child: Center(
                              child: Text(
                                'No playlists for "$query"',
                                style: textTheme.labelMedium!.copyWith(
                                  fontWeight: FontWeight.normal,
                                  color: colorScheme.onSurface.withValues(
                                    alpha: 0.5,
                                  ),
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
                            final playlist = filtered[index];
                            final int originalIndex = allPlaylists.indexOf(
                              playlist,
                            );
                            final List<MusicModel> songs =
                                playlist['songs'] as List<MusicModel>;
                            return GestureDetector(
                              onTap: () {
                                HapticFeedback.lightImpact();
                                context.pushNamed(
                                  PlaylistDetailView.name,
                                  pathParameters: {
                                    'index': originalIndex.toString(),
                                  },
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
                                      color: AppColors.kBlack.withValues(
                                        alpha: 0.1,
                                      ),
                                      blurRadius: 148.4,
                                    ),
                                  ],
                                  color: isDarkMode
                                      ? colorScheme.onSurface.withValues(
                                          alpha: 0.07,
                                        )
                                      : colorScheme.surface,
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      height: 46,
                                      width: 46,
                                      clipBehavior: Clip.hardEdge,
                                      decoration: ShapeDecoration(
                                        color: originalIndex == 0
                                            ? colorScheme.primary
                                            : null,
                                        shape: SmoothRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                          smoothness: 1,
                                        ),
                                      ),
                                      child: originalIndex == 0
                                          ? Icon(
                                              Icons.favorite_outline_rounded,
                                              color: colorScheme.onPrimary,
                                            )
                                          : Image.asset(
                                              'assets/images/dummy_image_${originalIndex + 1}.png',
                                              fit: BoxFit.cover,
                                            ),
                                    ),
                                    10.width,
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          playlist['title'],
                                          style: textTheme.headlineMedium!
                                              .copyWith(fontSize: 12.sp),
                                        ),
                                        3.height,
                                        if (originalIndex == 0)
                                          Row(
                                            children: [
                                              SvgPicture.asset(
                                                AppAssets.pinIcon,
                                                height: 15,
                                              ),
                                              3.width,
                                              Text(
                                                'Auto playlist',
                                                style: textTheme.labelMedium!
                                                    .copyWith(
                                                      fontSize: 10.sp,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ],
                                          )
                                        else
                                          Text(
                                            '${songs.length} Tracks',
                                            style: textTheme.labelMedium!
                                                .copyWith(
                                                  fontSize: 10.sp,
                                                  fontWeight: FontWeight.normal,
                                                ),
                                          ),
                                      ],
                                    ),
                                    Spacer(),
                                    IconButton(
                                      onPressed: () {
                                        showModalBottomSheet(
                                          context: context,
                                          builder: (_) {
                                            return Container(
                                              padding: EdgeInsets.all(16),
                                              child: Column(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  ListTile(
                                                    leading: Icon(Icons.add),
                                                    title: Text('Add Song'),
                                                    onTap: () {
                                                      Navigator.pop(context);
                                                      showDialog(
                                                        context: context,
                                                        builder: (_) => AlertDialog(
                                                          title: Text(
                                                            'Select Song',
                                                          ),
                                                          content: SizedBox(
                                                            width: double
                                                                .maxFinite,
                                                            height: 300,
                                                            child: ListView.builder(
                                                              shrinkWrap: true,
                                                              itemCount: controller
                                                                  .availableSongs
                                                                  .length,
                                                              itemBuilder: (context, i) {
                                                                final song =
                                                                    controller
                                                                        .availableSongs[i];
                                                                return ListTile(
                                                                  title: Text(
                                                                    song.name,
                                                                  ),
                                                                  onTap: () {
                                                                    controller
                                                                        .addSongToPlaylist(
                                                                          originalIndex,
                                                                          song,
                                                                        );
                                                                    Navigator.pop(
                                                                      context,
                                                                    );
                                                                  },
                                                                );
                                                              },
                                                            ),
                                                          ),
                                                        ),
                                                      );
                                                    },
                                                  ),
                                                  ListTile(
                                                    leading: Icon(
                                                      Icons
                                                          .remove_circle_outline,
                                                    ),
                                                    title: Text('Remove Song'),
                                                    onTap: () {
                                                      Navigator.pop(context);
                                                      showDialog(
                                                        context: context,
                                                        builder: (_) => AlertDialog(
                                                          title: Text(
                                                            'Select Song to Remove',
                                                          ),
                                                          content: SizedBox(
                                                            width: double
                                                                .maxFinite,
                                                            height: 300,
                                                            child: ListView.builder(
                                                              shrinkWrap: true,
                                                              itemCount:
                                                                  songs.length,
                                                              itemBuilder: (context, i) {
                                                                final song =
                                                                    songs[i];
                                                                return ListTile(
                                                                  title: Text(
                                                                    song.name,
                                                                  ),
                                                                  onTap: () {
                                                                    controller
                                                                        .removeSongFromPlaylist(
                                                                          originalIndex,
                                                                          i,
                                                                        );
                                                                    Navigator.pop(
                                                                      context,
                                                                    );
                                                                  },
                                                                );
                                                              },
                                                            ),
                                                          ),
                                                        ),
                                                      );
                                                    },
                                                  ),
                                                  ListTile(
                                                    leading: Icon(
                                                      Icons.delete,
                                                      color: Colors.red,
                                                    ),
                                                    title: Text(
                                                      'Delete Playlist',
                                                      style: TextStyle(
                                                        color: Colors.red,
                                                      ),
                                                    ),
                                                    onTap: () {
                                                      controller.deletePlaylist(
                                                        originalIndex,
                                                      );
                                                      Navigator.pop(context);
                                                    },
                                                  ),
                                                ],
                                              ),
                                            );
                                          },
                                        );
                                      },
                                      icon: Icon(
                                        Icons.more_vert_rounded,
                                        color: colorScheme.onSurface,
                                      ),
                                    ),
                                  ],
                                ), // end Row
                              ), // end Container
                            ); // end GestureDetector
                          },
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
