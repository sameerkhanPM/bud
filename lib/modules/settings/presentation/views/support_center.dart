import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:key_change_entertainment/core/components/labeled_widget.dart';
import 'package:key_change_entertainment/core/components/primary_animated_list.dart';
import 'package:key_change_entertainment/core/components/primary_button.dart';
import 'package:key_change_entertainment/core/components/secondary_text_field.dart';
import 'package:key_change_entertainment/core/extensions/sizedbox_extension.dart';

class SupportCenter extends StatelessWidget {
  const SupportCenter.builder(
    BuildContext context,
    GoRouterState state, {
    super.key,
  });

  static const String name = 'support-center';
  static const String path = 'support-center';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Change Password')),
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
              child: SecondaryTextField(
                controller: TextEditingController(text: 'Robert Smith'),
              ),
            ),
            12.height,
            LabeledWidget(
              label: 'Email',
              child: SecondaryTextField(
                controller: TextEditingController(text: 'robertsmith@xyz.com'),
              ),
            ),
            12.height,
            LabeledWidget(
              label: 'Subject',
              child: SecondaryTextField(
                controller: TextEditingController(),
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
