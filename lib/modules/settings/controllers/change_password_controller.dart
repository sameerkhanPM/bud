import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:key_change_entertainment/core/services/auth_service.dart';
import 'package:key_change_entertainment/core/utils/network_call.dart';
import 'package:key_change_entertainment/core/utils/toastification.dart';
import 'package:toastification/toastification.dart';

class ChangePasswordController extends GetxController {
  final oldPasswordController = TextEditingController();
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> updatePassword(BuildContext context) async {
    if (!formKey.currentState!.validate()) return;

    if (newPasswordController.text != confirmPasswordController.text) {
      AppToaster.showToast(
        'Validation Error',
        subTitle: 'Passwords do not match',
        type: ToastificationType.error,
      );
      return;
    }

    NetworkCall.networkCall(
      future: () async {
        await AuthService.instance.changePassword(
          oldPasswordController.text.trim(),
          newPasswordController.text.trim(),
        );
      },
      onComplete: (_) {
        AppToaster.showToast(
          'Success',
          subTitle: 'Password updated successfully',
          type: ToastificationType.success,
        );
        Navigator.pop(context);
      },
      onError: (e, s) {
        AppToaster.showToast(
          'Error',
          subTitle: e.toString(),
          type: ToastificationType.error,
        );
      },
    );
  }

  @override
  void onClose() {
    oldPasswordController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
