import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:key_change_entertainment/core/components/labeled_widget.dart';
import 'package:key_change_entertainment/core/components/primary_animated_list.dart';
import 'package:key_change_entertainment/core/components/primary_button.dart';
import 'package:key_change_entertainment/core/components/secondary_text_field.dart';
import 'package:key_change_entertainment/core/extensions/sizedbox_extension.dart';
import 'package:key_change_entertainment/modules/settings/controllers/change_password_controller.dart';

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
    return GetBuilder<ChangePasswordController>(
      init: ChangePasswordController(),
      builder: (controller) {
        return Scaffold(
          appBar: AppBar(title: const Text('Change Password')),
          body: Form(
            key: controller.formKey,
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
              child: PrimaryAnimatedList(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  LabeledWidget(
                    label: 'Old Password',
                    child: SecondaryTextField(
                      controller: controller.oldPasswordController,
                      isPasswordField: true,
                      hintText: 'Enter old password',
                    ),
                  ),
                  12.height,
                  LabeledWidget(
                    label: 'New Password',
                    child: SecondaryTextField(
                      controller: controller.newPasswordController,
                      isPasswordField: true,
                      hintText: 'Enter new password',
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter a new password';
                        }
                        if (value.length < 6) {
                          return 'Password must be at least 6 characters';
                        }
                        return null;
                      },
                    ),
                  ),
                  12.height,
                  LabeledWidget(
                    label: 'Confirm Password',
                    child: SecondaryTextField(
                      controller: controller.confirmPasswordController,
                      isPasswordField: true,
                      hintText: 'Confirm new password',
                      validator: (value) {
                        if (value != controller.newPasswordController.text) {
                          return 'Passwords do not match';
                        }
                        return null;
                      },
                    ),
                  ),
                  24.height,
                  PrimaryButton(
                    labelText: 'Update Password',
                    isLoading: controller.isLoading,
                    isDisabled: controller.isLoading,
                    onPressed: () => controller.updatePassword(context),
                    isExpanded: true,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
