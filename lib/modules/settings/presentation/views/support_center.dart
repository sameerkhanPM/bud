import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:key_change_entertainment/core/components/labeled_widget.dart';
import 'package:key_change_entertainment/core/components/primary_animated_list.dart';
import 'package:key_change_entertainment/core/components/primary_button.dart';
import 'package:key_change_entertainment/core/components/secondary_text_field.dart';
import 'package:key_change_entertainment/core/constants/constants.dart';
import 'package:key_change_entertainment/core/extensions/sizedbox_extension.dart';
import 'package:key_change_entertainment/core/managers/cache_manager.dart';

class SupportCenter extends StatefulWidget {
  const SupportCenter.builder(
    BuildContext context,
    GoRouterState state, {
    super.key,
  });

  static const String name = 'support-center';
  static const String path = 'support-center';

  @override
  State<SupportCenter> createState() => _SupportCenterState();
}

class _SupportCenterState extends State<SupportCenter> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController subjectController = TextEditingController();
  final TextEditingController messageController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final CacheManager cacheManager = CacheManager.instance;

      nameController.text =
          await cacheManager.getData(AppConstants.username) ?? 'Robert Smith';
      emailController.text =
          await cacheManager.getData(AppConstants.email) ??
          'robertsmith@xyz.com';
    });
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    subjectController.dispose();
    messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Support Center')),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Padding(
        padding: const EdgeInsets.all(20),
        child: PrimaryButton(
          labelText: 'Send Message',
          isExpanded: true,
          onPressed: () {},
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 20),
        child: PrimaryAnimatedList(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            LabeledWidget(
              label: 'Your Name',
              child: SecondaryTextField(controller: nameController),
            ),
            12.height,
            LabeledWidget(
              label: 'Email',
              child: SecondaryTextField(controller: emailController),
            ),
            12.height,
            LabeledWidget(
              label: 'Subject',
              child: SecondaryTextField(
                controller: subjectController,
                hintText: 'Write here',
              ),
            ),
            12.height,
            LabeledWidget(
              label: 'Message',
              child: SecondaryTextField(
                controller: TextEditingController(),
                hintText: 'Write here',
                maxLines: 4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
