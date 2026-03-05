import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:key_change_entertainment/config/theme/app_colors.dart';
import 'package:key_change_entertainment/core/components/app_bar.dart';
import 'package:key_change_entertainment/core/components/primary_animated_list.dart';
import 'package:key_change_entertainment/core/components/primary_button.dart';
import 'package:key_change_entertainment/core/components/smooth_corner/smooth_rectangle_border.dart';
import 'package:key_change_entertainment/core/extensions/sizedbox_extension.dart';
import 'package:key_change_entertainment/core/managers/cache_manager.dart';
import 'package:key_change_entertainment/core/managers/theme_manager.dart';
import 'package:key_change_entertainment/core/services/auth_service.dart';
import 'package:key_change_entertainment/core/utils/network_call.dart';
import 'package:key_change_entertainment/core/utils/toastification.dart';
import 'package:key_change_entertainment/modules/auth/presentation/views/sign_up_view.dart';
import 'package:key_change_entertainment/modules/settings/presentation/views/account_information.dart';
import 'package:key_change_entertainment/modules/settings/presentation/views/appearance_and_personalization.dart';
import 'package:key_change_entertainment/modules/settings/presentation/views/change_password.dart';
import 'package:key_change_entertainment/modules/settings/presentation/views/playback_and_audio.dart';
import 'package:key_change_entertainment/modules/settings/presentation/views/privacy_policy.dart';
import 'package:key_change_entertainment/modules/settings/presentation/views/faq.dart';
import 'package:key_change_entertainment/modules/settings/presentation/views/support_center.dart';

class SettingsView extends StatefulWidget {
  const SettingsView.builder(
    BuildContext context,
    GoRouterState state, {
    super.key,
  });

  static final String name = 'settings';
  static final String path = '/settings';

  static final _settingItems = [
    {
      'name': 'Account Information',
      'icon': 'assets/icons/profile_icon.svg',
      'route': AccountInformation.name,
    },
    {
      'name': 'Appearance & Personalization',
      'icon': 'assets/icons/appearance_icon.svg',
      'route': AppearanceAndPersonalization.name,
    },
    {
      'name': 'Playback & Audio',
      'icon': 'assets/icons/audio_icon.svg',
      'route': PlaybackAndAudio.name,
    },
    {
      'name': 'Change Password',
      'icon': 'assets/icons/change_password_icon.svg',
      'route': ChangePassword.name,
    },
    // {
    //   'name': 'Subscription Management',
    //   'icon': 'assets/icons/subscription_icon.svg',
    //   'route': '',
    // },
    {
      'name': 'Support Center',
      'icon': 'assets/icons/support_center_icon.svg',
      'route': SupportCenter.name,
    },
    {
      'name': 'Privacy Policy',
      'icon': 'assets/icons/privacy_policy_icon.svg',
      'route': PrivacyPolicy.name,
    },
    {
      'name': 'FAQ',
      'icon': 'assets/icons/support_center_icon.svg',
      'route': FAQ.name,
    },
  ];

  @override
  State<SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends State<SettingsView> {
  final TextEditingController _searchController = TextEditingController();
  final ValueNotifier<String> _searchQuery = ValueNotifier('');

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
    final baseItems = SettingsView._settingItems.where((item) {
      if (item['name'] == 'Change Password' &&
          AuthService.instance.isGoogleUser) {
        return false;
      }
      return true;
    }).toList();

    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 20),
        child: PrimaryAnimatedList(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            AppBarWidget(
              title: ValueNotifier('Settings'),
              textTheme: textTheme,
              colorScheme: colorScheme,
              searchController: _searchController,
              hintText: 'Search settings...',
              onChanged: (value) {
                _searchQuery.value = value ?? '';
              },
            ),
            20.height,
            ValueListenableBuilder<String>(
              valueListenable: _searchQuery,
              builder: (context, query, _) {
                final filteredItems = query.isEmpty
                    ? baseItems
                    : baseItems
                          .where(
                            (item) => item['name']!.toLowerCase().contains(
                              query.toLowerCase(),
                            ),
                          )
                          .toList();

                return Container(
                  decoration: ShapeDecoration(
                    shape: SmoothRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                      smoothness: 1,
                    ),
                    color: isDarkMode
                        ? colorScheme.onSurface.withValues(alpha: 0.07)
                        : colorScheme.surface,
                    shadows: isDarkMode
                        ? null
                        : [
                            BoxShadow(
                              offset: Offset(0, 39),
                              color: AppColors.kBlack.withValues(alpha: 0.1),
                              blurRadius: 148.4,
                            ),
                          ],
                  ),
                  child: Column(
                    children: [
                      if (filteredItems.isEmpty && query.isNotEmpty)
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: 30),
                          child: Center(
                            child: Text(
                              'No settings for "$query"',
                              style: textTheme.labelMedium!.copyWith(
                                fontWeight: FontWeight.normal,
                                color: colorScheme.onSurface.withValues(
                                  alpha: 0.5,
                                ),
                              ),
                            ),
                          ),
                        )
                      else
                        AnimationLimiter(
                          child: ListView.separated(
                            padding: EdgeInsets.all(15),
                            shrinkWrap: true,
                            separatorBuilder: (_, __) => Divider(
                              color: colorScheme.onSurface.withValues(
                                alpha: 0.1,
                              ),
                            ),
                            itemCount: filteredItems.length,
                            itemBuilder: (context, index) {
                              return AnimationConfiguration.staggeredList(
                                position: index,
                                duration: const Duration(milliseconds: 375),
                                child: SlideAnimation(
                                  verticalOffset: 50.0,
                                  child: FadeInAnimation(
                                    child: InkWell(
                                      onTap: () {
                                        HapticFeedback.lightImpact();
                                        context.goNamed(
                                          filteredItems[index]['route']!,
                                        );
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 7.5,
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                SvgPicture.asset(
                                                  filteredItems[index]['icon']!,
                                                  color: colorScheme.onSurface,
                                                ),
                                                12.width,
                                                Text(
                                                  filteredItems[index]['name']!,
                                                  style: textTheme
                                                      .headlineMedium!
                                                      .copyWith(
                                                        fontSize: 12.sp,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                      ),
                                                ),
                                              ],
                                            ),

                                            Icon(
                                              Icons.arrow_forward_ios_rounded,
                                              color: colorScheme.onSurface
                                                  .withValues(alpha: 0.15),
                                              size: 13,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      Padding(
                        padding: const EdgeInsets.only(
                          left: 15,
                          right: 15,
                          bottom: 15,
                        ),
                        child: PrimaryButton(
                          labelText: 'Logout',
                          onPressed: () {
                            NetworkCall.networkCall(
                              future: () async {
                                await CacheManager.instance.clearAllData();
                                await AuthService.instance.signOut();
                              },
                              onError: (error, stackTrace) {
                                AppToaster.showToast(
                                  'Error',
                                  subTitle: error.toString(),
                                  type: ToastificationType.error,
                                );
                                log(error.toString(), stackTrace: stackTrace);
                              },
                              onComplete: (_) {
                                AppToaster.showToast(
                                  'Logout',
                                  subTitle: 'You logged out',
                                  type: ToastificationType.error,
                                );
                                context.goNamed(SignUpView.name);
                              },
                            );
                          },
                          isExpanded: true,
                          backgroundColor: colorScheme.error,
                          labelColor: colorScheme.onError,
                          borderColor: colorScheme.error,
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
    );
  }
}
