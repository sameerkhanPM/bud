import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:key_change_entertainment/config/theme/app_colors.dart';
import 'package:key_change_entertainment/core/components/primary_animated_list.dart';
import 'package:key_change_entertainment/core/components/smooth_corner/smooth_rectangle_border.dart';
import 'package:key_change_entertainment/core/extensions/sizedbox_extension.dart';
import 'package:key_change_entertainment/core/managers/theme_manager.dart';

class PrivacyPolicy extends StatelessWidget {
  const PrivacyPolicy.builder(
    BuildContext context,
    GoRouterState state, {
    super.key,
  });

  static const String name = 'privacy-policy';
  static const String path = 'privacy-policy';

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    ColorScheme colorScheme = Theme.of(context).colorScheme;
    bool isDarkMode = Get.find<ThemeManager>().isDarkMode;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(
            Platform.isIOS
                ? Icons.arrow_back_ios_new_rounded
                : Icons.arrow_back,
          ),
          onPressed: () => context.pop(),
        ),
        title: Text('Privacy Policy'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: PrimaryAnimatedList(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Section
            _buildHeaderCard(context, textTheme, colorScheme, isDarkMode),
            20.height,

            // Section 1: Information We Collect
            _buildSectionCard(
              context: context,
              textTheme: textTheme,
              colorScheme: colorScheme,
              isDarkMode: isDarkMode,
              icon: Icons.info_outline,
              title: '1. Information We Collect',
              children: [
                _buildSubsection(
                  textTheme: textTheme,
                  colorScheme: colorScheme,
                  title: 'A. Personal Information You Provide',
                  content:
                      'We may collect personal information you voluntarily provide when using the App, including:',
                  items: [
                    'Account information: name, email address, username, profile photo.',
                    'Contact information: email used for customer support or feedback.',
                    'Payment information: processed by third-party payment providers.',
                  ],
                ),
                15.height,
                _buildSubsection(
                  textTheme: textTheme,
                  colorScheme: colorScheme,
                  title: 'B. Automatically Collected Information',
                  content:
                      'We may automatically collect device information, usage data, log data, cookies, and similar technologies.',
                ),
                15.height,
                _buildSubsection(
                  textTheme: textTheme,
                  colorScheme: colorScheme,
                  title: 'C. Children\'s Data',
                  content:
                      'We do not knowingly collect personal information from children under 13 without parental consent.',
                ),
              ],
            ),
            15.height,

            // Section 2: How We Use Your Information
            _buildSectionCard(
              context: context,
              textTheme: textTheme,
              colorScheme: colorScheme,
              isDarkMode: isDarkMode,
              icon: Icons.how_to_reg,
              title: '2. How We Use Your Information',
              content:
                  'We use your information to operate and improve the App, personalize your experience, process transactions, provide support, ensure legal compliance, and prevent fraudulent activity.',
            ),
            15.height,

            // Section 3: Sharing Your Information
            _buildSectionCard(
              context: context,
              textTheme: textTheme,
              colorScheme: colorScheme,
              isDarkMode: isDarkMode,
              icon: Icons.share,
              title: '3. Sharing Your Information',
              content:
                  'We do not sell your information. We may share data with service providers, for legal reasons, or during business transfers.',
            ),
            15.height,

            // Section 4: Your Choices and Rights
            _buildSectionCard(
              context: context,
              textTheme: textTheme,
              colorScheme: colorScheme,
              isDarkMode: isDarkMode,
              icon: Icons.settings,
              title: '4. Your Choices and Rights',
              content:
                  'You may access, correct, or request deletion of your data, depending on your jurisdiction.',
            ),
            15.height,

            // Section 5: Data Security
            _buildSectionCard(
              context: context,
              textTheme: textTheme,
              colorScheme: colorScheme,
              isDarkMode: isDarkMode,
              icon: Icons.security,
              title: '5. Data Security',
              content:
                  'We implement reasonable safeguards but cannot guarantee absolute security.',
            ),
            15.height,

            // Section 6: International Data Transfers
            _buildSectionCard(
              context: context,
              textTheme: textTheme,
              colorScheme: colorScheme,
              isDarkMode: isDarkMode,
              icon: Icons.public,
              title: '6. International Data Transfers',
              content:
                  'Your information may be processed in the United States.',
            ),
            15.height,

            // Section 7: Third-Party Links and Services
            _buildSectionCard(
              context: context,
              textTheme: textTheme,
              colorScheme: colorScheme,
              isDarkMode: isDarkMode,
              icon: Icons.link,
              title: '7. Third-Party Links and Services',
              content:
                  'We are not responsible for third-party privacy practices.',
            ),
            15.height,

            // Section 8: Changes to This Privacy Policy
            _buildSectionCard(
              context: context,
              textTheme: textTheme,
              colorScheme: colorScheme,
              isDarkMode: isDarkMode,
              icon: Icons.update,
              title: '8. Changes to This Privacy Policy',
              content:
                  'We may update this Policy; continued use of the App indicates acceptance.',
            ),
            15.height,

            // Section 9: Contact Us
            _buildContactCard(context, textTheme, colorScheme, isDarkMode),
            30.height,
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderCard(
    BuildContext context,
    TextTheme textTheme,
    ColorScheme colorScheme,
    bool isDarkMode,
  ) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: ShapeDecoration(
        shape: SmoothRectangleBorder(
          borderRadius: BorderRadius.circular(15),
          smoothness: 1,
        ),
        color: isDarkMode
            ? colorScheme.onSurface.withValues(alpha: 0.07)
            : colorScheme.surface,
        shadows: isDarkMode
            ? null
            : [
                BoxShadow(
                  offset: Offset(0, 10),
                  color: AppColors.kBlack.withValues(alpha: 0.06),
                  blurRadius: 148.4,
                ),
              ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.privacy_tip, color: colorScheme.primary, size: 28),
              12.width,
              Expanded(
                child: Text(
                  'Privacy Policy for Cuddle Buddies Bedtime',
                  style: textTheme.headlineSmall!.copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: 14.sp,
                  ),
                ),
              ),
            ],
          ),
          12.height,
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: ShapeDecoration(
              shape: SmoothRectangleBorder(
                borderRadius: BorderRadius.circular(8),
                smoothness: 1,
              ),
              color: colorScheme.primary.withValues(alpha: 0.1),
            ),
            child: Text(
              'Last Updated: 12/9/2025',
              style: textTheme.labelMedium!.copyWith(
                color: colorScheme.primary,
                fontWeight: FontWeight.w600,
                fontSize: 9.sp,
              ),
            ),
          ),
          15.height,
          Text(
            'Key Change Entertainment LLC ("Company," "we," "us," or "our") is committed to protecting your privacy. This Privacy Policy explains how we collect, use, disclose, and safeguard your information when you use the Cuddle Buddies Bedtime mobile application ("App").',
            style: textTheme.bodyMedium!.copyWith(
              height: 1.5,
              fontSize: 11.sp,
              fontWeight: FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionCard({
    required BuildContext context,
    required TextTheme textTheme,
    required ColorScheme colorScheme,
    required bool isDarkMode,
    required IconData icon,
    required String title,
    String? content,
    List<Widget>? children,
  }) {
    return Container(
      padding: EdgeInsets.all(18),
      decoration: ShapeDecoration(
        shape: SmoothRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          smoothness: 1,
        ),
        color: isDarkMode
            ? colorScheme.onSurface.withValues(alpha: 0.07)
            : colorScheme.surface,
        shadows: isDarkMode
            ? null
            : [
                BoxShadow(
                  offset: Offset(0, 4),
                  color: AppColors.kBlack.withValues(alpha: 0.04),
                  blurRadius: 20,
                ),
              ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: colorScheme.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: colorScheme.primary, size: 20),
              ),
              12.width,
              Expanded(
                child: Text(
                  title,
                  style: textTheme.titleMedium!.copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: 14.sp,
                    color: colorScheme.onSurface,
                  ),
                ),
              ),
            ],
          ),
          if (content != null) ...[
            12.height,
            Text(
              content,
              style: textTheme.bodyMedium!.copyWith(
                height: 1.6,
                fontSize: 11.sp,
              ),
            ),
          ],
          if (children != null) ...[12.height, ...children],
        ],
      ),
    );
  }

  Widget _buildSubsection({
    required TextTheme textTheme,
    required ColorScheme colorScheme,
    required String title,
    required String content,
    List<String>? items,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: textTheme.titleSmall!.copyWith(
            fontWeight: FontWeight.w600,
            color: colorScheme.primary,
            fontSize: 12.sp,
          ),
        ),
        8.height,
        Text(
          content,
          style: textTheme.bodyMedium!.copyWith(height: 1.5, fontSize: 11.sp),
        ),
        if (items != null) ...[
          10.height,
          ...items.map(
            (item) => Padding(
              padding: EdgeInsets.only(left: 20, top: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: EdgeInsets.only(top: 6, right: 10),
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                      color: colorScheme.primary,
                      shape: BoxShape.circle,
                    ),
                  ),
                  Expanded(
                    child: Text(
                      item,
                      style: textTheme.bodySmall!.copyWith(
                        height: 1.5,
                        fontSize: 10.sp,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildContactCard(
    BuildContext context,
    TextTheme textTheme,
    ColorScheme colorScheme,
    bool isDarkMode,
  ) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: ShapeDecoration(
        shape: SmoothRectangleBorder(
          borderRadius: BorderRadius.circular(15),
          smoothness: 1,
          side: BorderSide(
            color: colorScheme.primary.withValues(alpha: 0.2),
            width: 1,
          ),
        ),
        color: colorScheme.primary.withValues(alpha: 0.05),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.contact_support, color: colorScheme.primary, size: 24),
              12.width,
              Text(
                '9. Contact Us',
                style: textTheme.titleLarge!.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colorScheme.primary,
                  fontSize: 16.sp,
                ),
              ),
            ],
          ),
          20.height,
          _buildContactItem(
            icon: Icons.business,
            label: 'Company',
            value: 'Key Change Entertainment LLC',
            textTheme: textTheme,
            colorScheme: colorScheme,
          ),
          12.height,
          _buildContactItem(
            icon: Icons.email,
            label: 'Email',
            value: 'support@keychangeent.com',
            textTheme: textTheme,
            colorScheme: colorScheme,
          ),
          12.height,
          _buildContactItem(
            icon: Icons.location_on,
            label: 'Address',
            value: '123 Main St, Anytown, USA 12345',
            textTheme: textTheme,
            colorScheme: colorScheme,
          ),
        ],
      ),
    );
  }

  Widget _buildContactItem({
    required IconData icon,
    required String label,
    required String value,
    required TextTheme textTheme,
    required ColorScheme colorScheme,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: colorScheme.primary),
        12.width,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: textTheme.labelSmall!.copyWith(
                  color: colorScheme.onSurface.withValues(alpha: 0.6),
                  fontSize: 9.sp,
                ),
              ),
              4.height,
              Text(
                value,
                style: textTheme.bodyMedium!.copyWith(
                  fontWeight: FontWeight.w500,
                  fontSize: 11.sp,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
