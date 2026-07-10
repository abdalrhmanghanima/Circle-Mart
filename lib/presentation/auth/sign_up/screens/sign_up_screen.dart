import 'package:circle_mart_app/core/app_theme/app_colors.dart';
import 'package:circle_mart_app/core/app_theme/text_styles.dart';
import 'package:circle_mart_app/core/extensions/num_extensions.dart';
import 'package:circle_mart_app/core/navigator/navigator.dart';
import 'package:circle_mart_app/core/resources/app_translate.dart';
import 'package:circle_mart_app/core/utils/app_icons.dart';
import 'package:circle_mart_app/presentation/auth/login/widgets/custom_text_form_field.dart';
import 'package:circle_mart_app/presentation/auth/sign_up/provider/register_provider.dart';
import 'package:circle_mart_app/presentation/auth/sign_up/provider/select_city/city_provider.dart';
import 'package:circle_mart_app/presentation/auth/sign_up/widgets/city_bottom_sheet.dart';
import 'package:circle_mart_app/presentation/auth/sign_up/widgets/custom_name_form_field.dart';
import 'package:circle_mart_app/presentation/home/screens/home_screen.dart';
import 'package:circle_mart_app/presentation/home/tabs/settings/provider/pick_image/image_picker_provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../components/custom_app_bar/custom_app_bar.dart';
import '../../../components/custom_button/custom_button.dart';
import '../provider/user_invitation/user_invitation_provider.dart';

class SignUpScreen extends ConsumerStatefulWidget {
  final String phone;
  final String phoneCode;
  const SignUpScreen(this.phone, this.phoneCode, {super.key});

  @override
  ConsumerState<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends ConsumerState<SignUpScreen> {
  final TextEditingController fNameController = TextEditingController();
  final TextEditingController lNameController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController codeController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    fNameController.dispose();
    lNameController.dispose();
    cityController.dispose();
    codeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isArabic = context.locale.languageCode == "ar";
    final isInvited = ref.watch(isInvitedProvider);
    final registerState = ref.watch(registerProvider);
    final selectedCity = ref.watch(selectedCityProvider);
    final image = ref.watch(imagePickerProvider);
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: CustomAppBar(
        title: AppTranslate.createAccount.tr(),
        iconPath: isArabic ? AppIcons.arrowRight : AppIcons.arrowLeft,
        showToolBar: true,
        spacing: 0,
        fontSize: 18,
        onPressed: () => NavigatorHandler.pop(),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsetsDirectional.only(
              start: 16,
              end: 16,
              top: 20,
              bottom: 30,
            ),
            child: Form(
              key: formKey,
              child: Column(
                children: [
                  Container(
                    height: 124.w,
                    width: 124.w,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.grayLight),
                    ),
                    child: InkWell(
                      onTap: () {
                        ref
                            .read(imagePickerProvider.notifier)
                            .pickImage();
                      },
                      child: Stack(
                        children: [
                          Center(
                            child: image != null
                                ? ClipRRect(
                                    borderRadius: BorderRadius.circular(16.r),
                                    child: Image.file(
                                      image,
                                      width: 124.w,
                                      height: 124.w,
                                      fit: BoxFit.cover,
                                    ),
                                  )
                                : const Icon(Icons.person),
                          ),
                          PositionedDirectional(
                            bottom: 3.5,
                            start: 5,
                            child: SvgPicture.asset(
                              AppIcons.addRed,
                              height: 22.w,
                              width: 22.w,
                            ),
                          ),
                        ],
                      ),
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
                            if (value == null || value.trim().isEmpty) {
                              return AppTranslate.firstNameRequired.tr();
                            }

                            if (value.trim().length < 2) {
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
                            if (value == null || value.trim().isEmpty) {
                              return AppTranslate.lastNameRequired.tr();
                            }

                            if (value.trim().length < 2) {
                              return AppTranslate.invalidLastName.tr();
                            }

                            return null;
                          },
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 32.h),
                  CustomTextFormField(
                    controller: cityController,
                    readOnly: true,
                    hintText: AppTranslate.city.tr(),
                    textAlign: TextAlign.start,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return AppTranslate.selectCity.tr();
                      }
                      return null;
                    },
                    suffixIcon: Padding(
                      padding: const EdgeInsets.all(20),
                      child: SvgPicture.asset(AppIcons.arrowDown),
                    ),
                    prefixIcon: Padding(
                      padding: const EdgeInsetsDirectional.only(
                        start: 13,
                        top: 10,
                        bottom: 10,
                        end: 8,
                      ),
                      child: SvgPicture.asset(AppIcons.city),
                    ),
                    onTap: () async {
                      final city = await showCityBottomSheet(context);
                      if (city != null) {
                        ref.read(selectedCityProvider.notifier).state = city;
                        cityController.text = city.title;
                      }
                    },
                  ),
                  SizedBox(height: 32.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      GestureDetector(
                        onTap: ref.read(isInvitedProvider.notifier).toggle,
                        child: Container(
                          width: 25.w,
                          height: 25.h,
                          decoration: BoxDecoration(
                            color: isInvited ? AppColors.red : AppColors.white,
                            border: Border.all(color: AppColors.gray),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: isInvited
                              ? Padding(
                                  padding: const EdgeInsets.all(5),
                                  child: SvgPicture.asset(
                                    AppIcons.checkWhite,
                                    fit: BoxFit.fitWidth,
                                  ),
                                )
                              : null,
                        ),
                      ),
                      SizedBox(width: 10.w),
                      Text(
                        AppTranslate.invitedByUser.tr(),
                        style: AppTextStyles().normalText(),
                      ),
                    ],
                  ),
                  SizedBox(height: 12.h),
                  isInvited
                      ? CustomTextFormField(
                          controller: codeController,
                          hintText: AppTranslate.enterCode.tr(),
                          textAlign: TextAlign.start,
                          hintColor: AppColors.gray,
                          validator: (value) {
                            if (isInvited &&
                                (value == null || value.trim().isEmpty)) {
                              return AppTranslate.enterInvitationCode;
                            }
                            return null;
                          },
                        )
                      : SizedBox.shrink(),
                ],
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: CustomButton(
            isLoading: registerState.isLoading,
                  title: AppTranslate.confirm.tr(),
                  onTap: () async {
                    if (!formKey.currentState!.validate()) return;
                    final image = ref.read(imagePickerProvider);

                    print("Image = ${image?.path}");
                    final success = await ref
                        .read(registerProvider.notifier)
                        .register(
                          firstName: fNameController.text,
                          lastName: lNameController.text,
                          phoneCode: widget.phoneCode,
                          phone: widget.phone,
                          cityId: selectedCity!.id,
                          invitationCode: codeController.text,
                          imagePath: image?.path,
                        );

                    if (!mounted) return;

                    if (success) {
                      NavigatorHandler.pushAndRemoveUntil(const HomeScreen());
                    }
                  },
                  bg: AppColors.red,
                ),
        ),
      ),
    );
  }
}
