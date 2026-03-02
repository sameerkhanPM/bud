import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:key_change_entertainment/core/components/primary_animated_list.dart';
import 'package:key_change_entertainment/core/components/primary_button.dart';
import 'package:key_change_entertainment/core/components/primary_text_field.dart';
import 'package:key_change_entertainment/core/constants/app_assets.dart';
import 'package:key_change_entertainment/core/extensions/sizedbox_extension.dart';
import 'package:key_change_entertainment/core/helper/input_validators.dart';
import 'package:key_change_entertainment/modules/auth/controllers/sign_in_controller.dart';
import 'package:key_change_entertainment/modules/auth/presentation/widgets/bg_widget.dart';

class ForgotPasswordView extends StatelessWidget {
  const ForgotPasswordView.builder(
    BuildContext context,
    GoRouterState state, {
    super.key,
  });

  static const String path = 'forgot-password';
  static const String name = 'forgot-password';

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    ColorScheme colorScheme = Theme.of(context).colorScheme;

    return GetBuilder<SignInController>(
      init: SignInController(),
      builder: (controller) {
        return Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            leading: IconButton(
              onPressed: () => context.pop(),
              icon: Icon(Icons.arrow_back_ios_new, color: colorScheme.onSurface),
            ),
          ),
          extendBodyBehindAppBar: true,
          body: BgWidget(
            child: SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: controller.isResetLinkSent
                      ? PrimaryAnimatedList(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                color: colorScheme.primary.withOpacity(0.1),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.mark_email_read_rounded,
                                size: 80,
                                color: colorScheme.primary,
                              ),
                            ),
                            30.height,
                            Text(
                              'Check Your Email',
                              style: textTheme.headlineMedium,
                              textAlign: TextAlign.center,
                            ),
                            10.height,
                            Text(
                              'We have sent a password recovery link to:\n${controller.emailController.text}',
                              style: textTheme.labelMedium,
                              textAlign: TextAlign.center,
                            ),
                            40.height,
                            PrimaryButton(
                              labelText: 'Back to Login',
                              isExpanded: true,
                              onPressed: () => context.pop(),
                            ),
                          ],
                        )
                      : PrimaryAnimatedList(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text('Forgot Password?', style: textTheme.headlineMedium),
                            Text(
                              'Enter your email address and we\'ll send you a link to reset your password.',
                              style: textTheme.labelMedium,
                            ),
                            30.height,
                            PrimaryTextField(
                              controller: controller.emailController,
                              hintText: 'Email Address',
                              validator: InputValidators.email,
                              backgroundColor: colorScheme.surface,
                              keyboardType: TextInputType.emailAddress,
                              prefix: SvgPicture.asset(
                                AppAssets.emailIcon,
                                color: colorScheme.onSurface,
                              ),
                            ),
                            40.height,
                            PrimaryButton(
                              labelText: 'Send Reset Link',
                              isExpanded: true,
                              onPressed: controller.forgotPassword,
                            ),
                            20.height,
                            Center(
                              child: TextButton(
                                onPressed: () => context.pop(),
                                child: Text(
                                  'Back to Login',
                                  style: textTheme.labelMedium!.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: colorScheme.primary,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
