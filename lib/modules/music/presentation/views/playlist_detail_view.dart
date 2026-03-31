import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:key_change_entertainment/core/components/track_image.dart';
import 'package:key_change_entertainment/core/extensions/sizedbox_extension.dart';
import 'package:key_change_entertainment/modules/music/controllers/music_controller.dart';
import 'package:key_change_entertainment/modules/music_player/models/music/music_model.dart';
import 'package:key_change_entertainment/modules/music_player/models/music_player/music_player_model.dart';
import 'package:key_change_entertainment/modules/music_player/presentation/views/music_player.dart';
import 'package:key_change_entertainment/modules/auth/presentation/widgets/bg_widget.dart';
import 'package:key_change_entertainment/core/utils/toastification.dart';

class PlaylistDetailView extends StatelessWidget {
  final int playlistIndex;

  const PlaylistDetailView({super.key, required this.playlistIndex});

  static const String name = 'playlist-detail';
  static const String path = 'playlist-detail/:index';

  @override
  Widget build(BuildContext context) {
    ColorScheme colorScheme = Theme.of(context).colorScheme;
    TextTheme textTheme = Theme.of(context).textTheme;

    return GetBuilder<MusicController>(
      builder: (controller) {
        if (playlistIndex >= controller.playlists.length) {
          return const Scaffold(
            body: Center(child: Text('Playlist not found')),
          );
        }

        final playlist = controller.playlists[playlistIndex];
        final String title = playlist['title'];
        final List<MusicModel> playlistSongs =
            playlist['songs'] as List<MusicModel>;

        return Scaffold(
          extendBodyBehindAppBar: true,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            leading: IconButton(
              onPressed: () => context.pop(),
              icon: Icon(
                Icons.arrow_back_ios_new,
                color: colorScheme.onSurface,
              ),
            ),
            title: Text(
              title,
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          body: BgWidget(
            child: SafeArea(
              child: Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      padding: const EdgeInsets.all(15),
                      itemCount: playlistSongs.length,
                      itemBuilder: (context, index) {
                        final song = playlistSongs[index];
                        return ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: TrackImage(
                              image: song.image,
                              width: 50,
                              height: 50,
                              fit: BoxFit.cover,
                            ),
                          ),
                          title: Text(
                            song.name,
                            style: textTheme.bodyLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          trailing: IconButton(
                            icon: const Icon(
                              Icons.remove_circle_outline,
                              color: Colors.red,
                            ),
                            onPressed: () => controller.removeSongFromPlaylist(
                              playlistIndex,
                              index,
                            ),
                          ),
                          onTap: () {
                            HapticFeedback.lightImpact();
                            context.pushNamed(
                              MusicPlayer.name,
                              extra: MusicPlayerModel(
                                musicList: playlistSongs,
                                currentIndex: index,
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
                  _buildAddMusicSection(context, controller, playlistIndex),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildAddMusicSection(
    BuildContext context,
    MusicController controller,
    int pIndex,
  ) {
    ColorScheme colorScheme = Theme.of(context).colorScheme;
    TextTheme textTheme = Theme.of(context).textTheme;

    final List<MusicModel> playlistSongs =
        controller.playlists[pIndex]['songs'] as List<MusicModel>;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
        boxShadow: [
          BoxShadow(
            color: colorScheme.onSurface.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Add Music to Playlist',
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          SizedBox(
            height: 140,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: controller.availableSongs.length,
              itemBuilder: (context, index) {
                final song = controller.availableSongs[index];
                final isAdded = playlistSongs.any(
                  (s) => s.audioPath == song.audioPath,
                );
                return GestureDetector(
                  onTap: () {
                    if (!isAdded) {
                      controller.addSongToPlaylist(pIndex, song);
                    } else {
                      AppToaster.showToast(
                        'Notice',
                        subTitle: 'Already in playlist',
                        type: ToastificationType.info,
                      );
                    }
                  },
                  child: Container(
                    width: 100,
                    margin: const EdgeInsets.only(right: 15),
                    child: Column(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Stack(
                            children: [
                              TrackImage(
                                image: song.image,
                                width: 80,
                                height: 80,
                                fit: BoxFit.cover,
                              ),
                              Positioned.fill(
                                child: Container(
                                  color: isAdded
                                      ? Colors.black45
                                      : Colors.black26,
                                  child: Icon(
                                    isAdded
                                        ? Icons.check_circle_rounded
                                        : Icons.add,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        8.height,
                        Text(
                          song.name,
                          style: textTheme.labelSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
