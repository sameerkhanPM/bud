import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:key_change_entertainment/config/theme/app_colors.dart';
import 'package:key_change_entertainment/core/components/primary_animated_list.dart';
import 'package:key_change_entertainment/core/components/primary_text_field.dart';
import 'package:key_change_entertainment/core/constants/app_assets.dart';

class AuthView extends StatelessWidget {
  const AuthView.builder(
    BuildContext context,
    GoRouterState state, {
    super.key,
  });

  static const String path = '/auth';
  static const String name = 'auth';

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    ColorScheme colorScheme = Theme.of(context).colorScheme;
    return Scaffold(
      body: Stack(
        children: [
          SvgPicture.asset(AppAssets.bgArt),

          /// 🔥 BACKGROUND BLUR + WHITE OVERLAY
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 48.6, sigmaY: 48.6),
            child: Container(
              color: AppColors.kWhite.withValues(alpha: 0.5),
              height: double.infinity,
              width: double.infinity,
            ),
          ),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: PrimaryAnimatedList(
                  spacing: 5,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Create Your Account',
                      style: textTheme.headlineMedium,
                    ),
                    Text(
                      'Get started with personalized venue recommendations.',
                      style: textTheme.labelMedium,
                    ),
                    PrimaryTextField(
                      controller: TextEditingController(),
                      hintText: 'Full Name',
                      backgroundColor: colorScheme.surface,
                      prefix: SvgPicture.asset(AppAssets.profileIcon),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
