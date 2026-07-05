import 'package:circle_mart_app/core/app_theme/app_colors.dart';
import 'package:circle_mart_app/core/extensions/num_extensions.dart';
import 'package:circle_mart_app/core/helpers/pref_helper.dart';
import 'package:circle_mart_app/core/navigator/navigator.dart';
import 'package:circle_mart_app/core/resources/app_translate.dart';
import 'package:circle_mart_app/core/utils/app_icons.dart';
import 'package:circle_mart_app/presentation/auth/sign_up/widgets/custom_name_form_field.dart';
import 'package:circle_mart_app/presentation/components/custom_network_image/custom_network_image.dart';
import 'package:circle_mart_app/presentation/components/custom_svg/custom_svg_icon.dart';

import 'package:circle_mart_app/presentation/home/tabs/settings/provider/pick_image/image_picker_provider.dart';
import 'package:circle_mart_app/presentation/home/tabs/settings/provider/user/user_provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../components/custom_app_bar/custom_app_bar.dart';
import '../../../../components/custom_button/custom_button.dart';
import '../provider/edit_profile/edit_profile_provider.dart';

class EditProfileScreen extends ConsumerStatefulWidget {
  const EditProfileScreen({super.key});

  @override
  ConsumerState<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends ConsumerState<EditProfileScreen> {
  final TextEditingController fNameController = TextEditingController();
  final TextEditingController lNameController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();

    final user = PrefHelper.getUser();

    if (user != null) {
      fNameController.text = user.firstName;
      lNameController.text = user.lastName;
    }
  }

  @override
  void dispose() {
    fNameController.dispose();
    lNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isArabic = context.locale.languageCode == "ar";
    final user = PrefHelper.getUser();
    final selectedImage = ref.watch(imagePickerProvider);
    final updateState = ref.watch(updateProfileProvider);
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: CustomAppBar(
        showToolBar: true,
        iconPath: isArabic ? AppIcons.arrowRight : AppIcons.arrowLeft,
        onPressed: () => Navigator.pop(context),
        title: AppTranslate.editAccount.tr(),
      ),
      body: Padding(
        padding: EdgeInsetsDirectional.only(
          start: 16.w,
          end: 16.w,
          top: 30.h,
          bottom: 30.h,
        ),
        child: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  height: 124.w,
                  width: 124.w,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: AppColors.red,
                      width: 1,
                    ),
                  ),
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(16.r),
                        child: selectedImage != null
                            ? Image.file(
                          selectedImage,
                          width: 124.w,
                          height: 124.w,
                          fit: BoxFit.cover,
                        )
                            : CustomNetworkImage(
                          url: user?.image,
                          width: 124.w,
                          height: 124.w,
                          boxFit: BoxFit.cover,
                        ),
                      ),
                      PositionedDirectional(
                        bottom: 5,
                        start: 4,
                        child: InkWell(
                          onTap: () {
                            ref.read(imagePickerProvider.notifier).pickImage();
                          },
                          child: CustomSvgIcon(
                            assetName: AppIcons.addRed,
                            height: 22.w,
                            width: 22.w,),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 32.h),
                Row(
                  children: [
                    Expanded(
                      child: CustomNameFormField(
                        controller: fNameController,
                        textAlign: TextAlign.center,
                        textInputType: TextInputType.name,
                        hintText: AppTranslate.firstName.tr(),
                        horizontal: 8,
                        vertical: 20,
                        validator: (value) {
                          if (value == null || value
                              .trim()
                              .isEmpty) {
                            return AppTranslate.firstNameRequired.tr();
                          }

                          if (value
                              .trim()
                              .length < 2) {
                            return AppTranslate.invalidFirstName.tr();
                          }

                          return null;
                        },
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: CustomNameFormField(
                        controller: lNameController,
                        textAlign: TextAlign.center,
                        textInputType: TextInputType.name,
                        hintText: AppTranslate.lastName.tr(),
                        horizontal: 8,
                        vertical: 20,
                        validator: (value) {
                          if (value == null || value
                              .trim()
                              .isEmpty) {
                            return AppTranslate.lastNameRequired.tr();
                          }

                          if (value
                              .trim()
                              .length < 2) {
                            return AppTranslate.invalidLastName.tr();
                          }

                          return null;
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: CustomButton(
            bg: AppColors.red,
            title: AppTranslate.confirm.tr(),
            isLoading: updateState.isLoading,
            onTap:() async{
              if (formKey.currentState!.validate()) {
                final user = PrefHelper.getUser();

                if (user != null &&
                    user.firstName == fNameController.text.trim() &&
                    user.lastName == lNameController.text.trim() &&
                    ref.read(imagePickerProvider) == null) {
                  Navigator.pop(context);
                  return;
                }
                final success = await ref
                    .read(updateProfileProvider.notifier)
                    .updateProfile(
                  firstName: fNameController.text.trim(),
                  lastName: lNameController.text.trim(),
                  imagePath: selectedImage?.path,
                );

                if (success && mounted){
                  ref.read(userProvider.notifier).refresh();
                  NavigatorHandler.pop();
                }
              }
            },
          ),
        ),
      ),
    );
  }
}
