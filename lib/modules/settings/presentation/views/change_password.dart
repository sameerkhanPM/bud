import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:key_change_entertainment/core/components/labeled_widget.dart';
import 'package:key_change_entertainment/core/components/primary_animated_list.dart';
import 'package:key_change_entertainment/core/components/secondary_text_field.dart';
import 'package:key_change_entertainment/core/extensions/sizedbox_extension.dart';

class ChangePassword extends StatelessWidget {
  const ChangePassword.builder(
    BuildContext context,
    GoRouterState state, {
    super.key,
  });

  static const String name = 'change-password';
  static const String path = 'change-password';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Change Password')),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 20),
        child: PrimaryAnimatedList(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            LabeledWidget(
              label: 'Old Password',
              child: SecondaryTextField(
                controller: TextEditingController(text: '123456'),
                isPasswordField: true,
              ),
            ),
            12.height,
            LabeledWidget(
              label: 'New Password',
              child: SecondaryTextField(
                controller: TextEditingController(text: '123456'),
                isPasswordField: true,
              ),
            ),
            12.height,
            LabeledWidget(
              label: 'Confirm Password',
              child: SecondaryTextField(
                controller: TextEditingController(text: '123456'),
                isPasswordField: true,
              ),
            ),
            12.height,
          ],
        ),
      ),
    );
  }
}
