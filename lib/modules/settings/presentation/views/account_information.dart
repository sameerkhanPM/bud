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
import 'package:key_change_entertainment/core/database/database.dart';
import 'package:key_change_entertainment/modules/auth/models/user_model.dart';
import 'package:key_change_entertainment/core/utils/toastification.dart';
import 'package:intl/intl.dart';
import 'package:key_change_entertainment/core/components/primary_button.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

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

  UserModel? user;
  bool isLoading = true;
  bool isSaving = false;

  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  bool isNameChanged = false;

  @override
  void initState() {
    super.initState();
    fullNameController.addListener(_onNameChanged);
    _loadUserData();
  }

  void _onNameChanged() {
    if (user != null) {
      final changed = fullNameController.text.trim() != user!.fullName;
      if (changed != isNameChanged) {
        setState(() => isNameChanged = changed);
      }
    }
  }

  Future<void> _loadUserData() async {
    String? userId = await cacheManager.getData(AppConstants.userId);
    if (userId != null) {
      user = await Database.instance.getUserById(userId);
      if (user != null) {
        fullNameController.text = user!.fullName;
        emailController.text = user!.email;
      }
    }
    setState(() => isLoading = false);
  }

  Future<void> _saveChanges() async {
    if (user == null) return;
    
    setState(() => isSaving = true);
    try {
      final updatedUser = user!.copyWith(
        fullName: fullNameController.text.trim(),
        updatedAt: DateTime.now(),
      );
      
      await Database.instance.updateUser(updatedUser);
      await cacheManager.saveData(AppConstants.username, updatedUser.fullName);
      
      setState(() => user = updatedUser);
      AppToaster.showToast('Success', subTitle: 'Profile updated successfully');
    } catch (e) {
      AppToaster.showToast('Error', subTitle: 'Failed to update profile', type: ToastificationType.error);
    } finally {
      setState(() => isSaving = false);
    }
  }

  @override
  void dispose() {
    fullNameController.removeListener(_onNameChanged);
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
            if (isLoading)
              const Center(child: CircularProgressIndicator())
            else ...[
              LabeledWidget(
                label: 'Full name',
                child: SecondaryTextField(
                  controller: fullNameController,
                  maxLength: 30,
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
                label: 'Member Since',
                child: SecondaryTextField(
                  controller: TextEditingController(
                    text: user?.createdAt != null
                        ? 'Joined on ${DateFormat('MMM yyyy').format(user!.createdAt!)}'
                        : 'N/A',
                  ),
                  enable: false,
                ),
              ),
              if (isNameChanged) ...[
                30.height,
                PrimaryButton(
                  labelText: 'Save Changes',
                  onPressed: _saveChanges,
                  isLoading: isSaving,
                  isExpanded: true,
                  fontSize: 14.sp,
                ),
              ],
            ],
          ],
        ),
      ),
    );
  }
}
