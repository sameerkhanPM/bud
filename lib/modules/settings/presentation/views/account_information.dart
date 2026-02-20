import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:key_change_entertainment/core/components/labeled_widget.dart';
import 'package:key_change_entertainment/core/components/primary_animated_list.dart';
import 'package:key_change_entertainment/core/components/secondary_text_field.dart';
import 'package:key_change_entertainment/core/constants/app_assets.dart';
import 'package:key_change_entertainment/core/constants/constants.dart';
import 'package:key_change_entertainment/core/extensions/sizedbox_extension.dart';
import 'package:key_change_entertainment/core/managers/cache_manager.dart';

class AccountInformation extends StatefulWidget {
  const AccountInformation.builder(
    BuildContext context,
    GoRouterState state, {
    super.key,
  });

  static const String name = 'account-information';
  static const String path = 'account-information';

  @override
  State<AccountInformation> createState() => _AccountInformationState();
}

class _AccountInformationState extends State<AccountInformation> {
  CacheManager get cacheManager => CacheManager.instance;

  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      String? fullName = await cacheManager.getData(AppConstants.username);
      String? email = await cacheManager.getData(AppConstants.email);

      fullNameController.text = fullName ?? 'John Doe';
      emailController.text = email ?? 'john.doe@example.com';
    });
  }

  @override
  void dispose() {
    fullNameController.dispose();
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ColorScheme colorScheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: Text('Account Information')),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 20),
        child: PrimaryAnimatedList(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            LabeledWidget(
              label: 'Full name',
              child: SecondaryTextField(
                controller: fullNameController,
                suffix: Padding(
                  padding: const EdgeInsets.all(12),
                  child: SvgPicture.asset(
                    AppAssets.editIcon,
                    color: colorScheme.onSurface,
                  ),
                ),
              ),
            ),
            12.height,
            LabeledWidget(
              label: 'Email',
              child: SecondaryTextField(
                controller: emailController,
                enable: false,
              ),
            ),
            12.height,
            LabeledWidget(
              label: 'Subscription Plan',
              child: SecondaryTextField(
                controller: TextEditingController(text: 'Premium (Monthly)'),
                enable: false,
                suffixText: 'Manage Plan',
              ),
            ),
            12.height,
            LabeledWidget(
              label: 'Member Since',
              child: SecondaryTextField(
                controller: TextEditingController(text: 'Joined on Oct 2025'),
                enable: false,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
