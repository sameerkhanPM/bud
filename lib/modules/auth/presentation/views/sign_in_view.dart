import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:go_router/go_router.dart';
import 'package:key_change_entertainment/core/components/primary_animated_list.dart';
import 'package:key_change_entertainment/core/components/primary_button.dart';
import 'package:key_change_entertainment/core/components/primary_text_field.dart';
import 'package:key_change_entertainment/core/components/radio_button.dart';
import 'package:key_change_entertainment/core/constants/app_assets.dart';
import 'package:key_change_entertainment/core/extensions/sizedbox_extension.dart';
import 'package:key_change_entertainment/core/helper/input_validators.dart';
import 'package:key_change_entertainment/modules/auth/controllers/sign_in_controller.dart';
import 'package:key_change_entertainment/modules/auth/presentation/views/forgot_password_view.dart';
import 'package:key_change_entertainment/modules/auth/presentation/views/sign_up_view.dart';
import 'package:key_change_entertainment/modules/auth/presentation/widgets/bg_widget.dart';

class SignInView extends StatelessWidget {
  const SignInView.builder(
    BuildContext context,
    GoRouterState state, {
    super.key,
  });

  static const String path = '/sign-in';
  static const String name = 'sign-in';

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    ColorScheme colorScheme = Theme.of(context).colorScheme;

    return GetBuilder(
      init: SignInController(),
      builder: (controller) {
        return Scaffold(
          body: BgWidget(
            child: SafeArea(
              child: Form(
                key: controller.formKey,
                child: Center(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: PrimaryAnimatedList(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Welcome Back!', style: textTheme.headlineMedium),
                        Text(
                          'Explore nightlife tailored just for you.',
                          style: textTheme.labelMedium,
                        ),
                        20.height,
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
                        10.height,
                        PrimaryTextField(
                          controller: controller.passwordController,
                          hintText: 'Password',
                          validator: InputValidators.password,
                          backgroundColor: colorScheme.surface,
                          isPasswordField: true,
                          keyboardType: TextInputType.visiblePassword,
                          prefix: SvgPicture.asset(
                            AppAssets.passwordIcon,
                            color: colorScheme.onSurface,
                          ),
                        ),
                        10.height,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                RadioButton(
                                  onChange: (_) =>
                                      controller.toggleIsRemember(),
                                  value: controller.isRememberMe,
                                ),
                                8.width,
                                Text(
                                  'Remember Me',
                                  style: textTheme.labelMedium,
                                ),
                              ],
                            ),
                            GestureDetector(
                              onTap: () =>
                                  context.pushNamed(ForgotPasswordView.name),
                              child: Text(
                                'Forgot Password?',
                                style: textTheme.labelMedium!.copyWith(
                                  fontWeight: FontWeight.bold,
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                            ),
                          ],
                        ),
                        50.height,
                        PrimaryButton(
                          labelText: 'Login',
                          isExpanded: true,
                          onPressed: controller.signIn,
                        ),
                        50.height,
                        Row(
                          spacing: 10,
                          children: [
                            Expanded(
                              child: Divider(
                                color: colorScheme.onSurface.withValues(
                                  alpha: 0.15,
                                ),
                              ),
                            ),
                            Text('OR', style: textTheme.labelMedium),
                            Expanded(
                              child: Divider(
                                color: colorScheme.onSurface.withValues(
                                  alpha: 0.15,
                                ),
                              ),
                            ),
                          ],
                        ),
                        50.height,
                        PrimaryButton(
                          labelText: 'Continue with Google',
                          icon: SvgPicture.asset(AppAssets.googleIcon),
                          backgroundColor: colorScheme.onSurface.withValues(
                            alpha: 0.07,
                          ),
                          labelColor: colorScheme.onSurface,
                          borderColor: colorScheme.surface,
                          fontWeight: FontWeight.normal,
                          isExpanded: true,
                          onPressed: controller.socialLogin,
                        ),
                        10.height,
                        PrimaryButton(
                          labelText: 'Continue with Facebook',
                          icon: SvgPicture.asset(AppAssets.facebookIcon),
                          backgroundColor: colorScheme.onSurface.withValues(
                            alpha: 0.07,
                          ),
                          borderColor: colorScheme.surface,
                          labelColor: colorScheme.onSurface,
                          fontWeight: FontWeight.normal,
                          isExpanded: true,
                          onPressed: controller.socialLogin,
                        ),
                        50.height,
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Don\'t have an account?',
                              style: textTheme.labelMedium,
                            ),
                            5.width,
                            GestureDetector(
                              onTap: () => context.pushNamed(SignUpView.name),
                              child: Text(
                                'Signup',
                                style: textTheme.labelMedium!.copyWith(
                                  fontWeight: FontWeight.bold,
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                            ),
                          ],
                        ),
                        // Get.find<ThemeManager>().getThemeModeSwitch(context),
                      ],
                    ),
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
