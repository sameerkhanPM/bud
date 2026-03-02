import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:key_change_entertainment/core/components/primary_action_button.dart';
import 'package:key_change_entertainment/core/components/primary_animated_list.dart';
import 'package:key_change_entertainment/core/components/primary_button.dart';
import 'package:key_change_entertainment/core/extensions/sizedbox_extension.dart';
import 'package:key_change_entertainment/core/services/auth_service.dart';
import 'package:key_change_entertainment/core/utils/network_call.dart';
import 'package:key_change_entertainment/core/utils/toastification.dart';
import 'package:key_change_entertainment/modules/auth/presentation/views/sign_up_view.dart';
import 'package:key_change_entertainment/modules/auth/presentation/widgets/bg_widget.dart';
import 'package:key_change_entertainment/modules/subscription/controllers/subscription_controller.dart';
import 'package:key_change_entertainment/modules/subscription/presentation/widgets/demo_songs_widget.dart';
import 'package:key_change_entertainment/modules/subscription/presentation/widgets/plan_card.dart';
import 'package:key_change_entertainment/modules/subscription/presentation/widgets/success_dialog.dart';


class SubscriptionView extends StatelessWidget {
  const SubscriptionView.builder(
    BuildContext context,
    GoRouterState state, {
    super.key,
  });

  static const String path = '/subscription';
  static const String name = 'subscription';

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    ColorScheme colorScheme = Theme.of(context).colorScheme;
    return GetBuilder<SubscriptionController>(
      init: SubscriptionController(),
      initState: (state) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          final controller = Get.find<SubscriptionController>();
          controller.successCallback = () {
            showDialog(
              context: context,
              builder: (context) {
                return SuccessDialog();
              },
            );
          };
        });
      },
      builder: (controller) {
        return Scaffold(
          floatingActionButton: Padding(
            padding: EdgeInsets.symmetric(horizontal: 15),
            child: PrimaryButton(
              labelText: 'Start Subscription',
              onPressed: () async {
                await controller.startSubscription();
              },
              isExpanded: true,
            ),
          ),
          floatingActionButtonLocation:
              FloatingActionButtonLocation.centerDocked,
          body: BgWidget(
            child: SafeArea(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: PrimaryAnimatedList(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    PrimaryActionButton(
                      actionText: 'Logout',
                      textColor: colorScheme.primary,
                      onPressed: () {
                        NetworkCall.networkCall(
                          future: () async {
                            await AuthService.instance.signOut();
                          },
                          onError: (error, stackTrace) {
                            AppToaster.showToast(
                              'Error',
                              subTitle: error.toString(),
                              type: ToastificationType.error,
                            );
                            log(error.toString(), stackTrace: stackTrace);
                          },
                          onComplete: (_) {
                            AppToaster.showToast(
                              'Logout',
                              subTitle: 'You logged out',
                              type: ToastificationType.error,
                            );
                            context.goNamed(SignUpView.name);
                          },
                        );
                      },
                      icon: Icon(
                        Platform.isIOS
                            ? Icons.arrow_back_ios_new_rounded
                            : Icons.arrow_back,
                        color: colorScheme.primary,
                      ),
                    ),
                    TextButton(
                      onPressed: () => controller.restorePurchases(),
                      child: Text(
                        'Restore Subscriptions',
                        style: textTheme.labelSmall?.copyWith(
                          color: colorScheme.primary,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                    Text('Choose Your Plan', style: textTheme.headlineMedium),
                    Text(
                      'Select a plan that best fits your needs',
                      style: textTheme.labelMedium,
                    ),
                    30.height,
                    DemoSongsWidget(),
                    10.height,
                    if (controller.isLoadingProducts)
                      const Center(child: CircularProgressIndicator())
                    else ...[
                      PlanCard(
                        planType: PlanType.silver,
                        isSelected: controller.planType == PlanType.silver,
                        price: controller.getPlanPrice(PlanType.silver),
                        onTap: () => controller.selectPlanType(PlanType.silver),
                      ),
                      10.height,
                      PlanCard(
                        planType: PlanType.gold,
                        isSelected: controller.planType == PlanType.gold,
                        price: controller.getPlanPrice(PlanType.gold),
                        onTap: () => controller.selectPlanType(PlanType.gold),
                      ),
                      10.height,
                      PlanCard(
                        planType: PlanType.platinum,
                        isSelected: controller.planType == PlanType.platinum,
                        price: controller.getPlanPrice(PlanType.platinum),
                        onTap: () => controller.selectPlanType(PlanType.platinum),
                      ),
                    ],
                    100.height,
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
