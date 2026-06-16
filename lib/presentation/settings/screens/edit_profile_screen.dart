import 'package:circle_mart_app/core/app_theme/app_colors.dart';
import 'package:circle_mart_app/core/extensions/num_extensions.dart';
import 'package:circle_mart_app/core/resources/app_translate.dart';
import 'package:circle_mart_app/core/utils/app_icons.dart';
import 'package:circle_mart_app/core/utils/app_images.dart';
import 'package:circle_mart_app/presentation/auth/sign_up/widgets/custom_name_form_field.dart';
import 'package:circle_mart_app/presentation/components/custom_asset_image/custom_asset_image.dart';
import 'package:circle_mart_app/presentation/components/custom_svg/CustomSvgIcon.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../components/custom_app_bar/custom_app_bar.dart';
import '../../components/custom_button/custom_button.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final TextEditingController fNameController = TextEditingController();
  final TextEditingController lNameController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  @override
  void dispose() {
    fNameController.dispose();
    lNameController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: CustomAppBar(
        showToolBar: true,
        iconPath:isArabic?AppIcons.arrowRight:AppIcons.arrowLeft,
        onPressed: () => Navigator.pop(context),
        title: AppTranslate.editAccount.tr(),
      ),
      body: Padding(
        padding: const EdgeInsetsDirectional.only(
          start: 16,
          end: 16,
          top: 30,
          bottom: 30,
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
                        borderRadius: BorderRadius.circular(18),
                        child:
                        CustomAssetImage(assetName: AppImages.user,width: 124.w,height: 124.w,boxFit: BoxFit.contain,)
                      ),
                      PositionedDirectional(
                        bottom: 5,
                        start: 4,
                        child: InkWell(
                          onTap: () {},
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
                  textDirection: Directionality.of(context),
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
            onTap: () {
              if (formKey.currentState!.validate()) {}
            },
          ),
        ),
      ),
    );
  }
}
