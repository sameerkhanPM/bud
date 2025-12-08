import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:key_change_entertainment/config/theme/app_colors.dart';
import 'package:key_change_entertainment/core/components/primary_animated_list.dart';
import 'package:key_change_entertainment/core/components/primary_drop_down_button.dart';
import 'package:key_change_entertainment/core/components/primary_switch.dart';
import 'package:key_change_entertainment/core/components/smooth_corner/smooth_rectangle_border.dart';
import 'package:key_change_entertainment/core/managers/theme_manager.dart';
import 'package:key_change_entertainment/modules/settings/controllers/playback_and_audio_controller.dart';

class PlaybackAndAudio extends StatelessWidget {
  const PlaybackAndAudio.builder(
    BuildContext context,
    GoRouterState state, {
    super.key,
  });

  static const String name = 'playback-and-audio';
  static const String path = 'playback-and-audio';

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PlaybackAndAudioController>(
      init: PlaybackAndAudioController(),
      builder: (controller) {
        return Scaffold(
          appBar: AppBar(title: Text('Playback & Audio')),
          body: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 15, vertical: 20),
            child: PrimaryAnimatedList(
              spacing: 10,
              children: [
                _card(
                  context: context,
                  title: 'Background Playback',
                  child: PrimarySwitch(
                    value: controller.backgroundPlayback,
                    onChanged: (value) {
                      controller.toggleBackgroundPlayback(value);
                    },
                  ),
                ),
                _card(
                  context: context,
                  title: 'Autoplay on Launch',
                  child: PrimarySwitch(
                    value: controller.autoplayOnLaunch,
                    onChanged: (value) {
                      controller.toggleAutoplayOnLaunch(value);
                    },
                  ),
                ),
                _card(
                  context: context,
                  title: 'Lock Screen Controls',
                  child: PrimarySwitch(
                    value: controller.lockScreenControls,
                    onChanged: (value) {
                      controller.toggleLockScreenControls(value);
                    },
                  ),
                ),
                _card(
                  context: context,
                  title: 'Bluetooth Auto-Connect',
                  child: PrimarySwitch(
                    value: controller.bluetoothAutoConnect,
                    onChanged: (value) {
                      controller.toggleBluetoothAutoConnect(value);
                    },
                  ),
                ),
                _card(
                  context: context,
                  title: 'Audio Quality',
                  child: PrimaryDropDownButton(
                    items: ['Low', 'Medium', 'High'],
                    onChanged: (value) {
                      controller.updateAudioQuality(value);
                    },
                    selectedValue: controller.audioQuality,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _card({
    required BuildContext context,
    required String title,
    required Widget child,
  }) {
    bool isDarkMode = Get.find<ThemeManager>().isDarkMode;
    ColorScheme colorScheme = Theme.of(context).colorScheme;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Container(
      padding: EdgeInsets.symmetric(vertical: 12, horizontal: 14),
      decoration: ShapeDecoration(
        shape: SmoothRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          smoothness: 1,
        ),
        shadows: isDarkMode
            ? null
            : [
                BoxShadow(
                  offset: Offset(0, 10),
                  color: AppColors.kBlack.withValues(alpha: 0.06),
                  blurRadius: 148.4,
                ),
              ],
        color: colorScheme.onSurface.withValues(alpha: 0.05),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(title, style: textTheme.labelMedium),
          child,
        ],
      ),
    );
  }
}
