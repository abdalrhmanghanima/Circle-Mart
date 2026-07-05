import 'package:circle_mart_app/core/app_theme/app_colors.dart';
import 'package:circle_mart_app/core/extensions/num_extensions.dart';
import 'package:circle_mart_app/core/resources/app_translate.dart';
import 'package:circle_mart_app/core/utils/app_icons.dart';
import 'package:circle_mart_app/core/utils/app_images.dart';
import 'package:circle_mart_app/presentation/components/custom_asset_image/custom_asset_image.dart';
import 'package:circle_mart_app/presentation/home/tabs/settings/provider/contact_us/contact_us_provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../components/custom_app_bar/custom_app_bar.dart';
import '../../../../components/custom_button/custom_button.dart';
import '../widgets/custom_contact_form_field.dart';

class ContactScreen extends ConsumerStatefulWidget {
  const ContactScreen({super.key});

  @override
  ConsumerState<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends ConsumerState<ContactScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController mailController = TextEditingController();
  final TextEditingController titleController = TextEditingController();
  final TextEditingController messageController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    mailController.dispose();
    titleController.dispose();
    messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isArabic = context.locale.languageCode == "ar";
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: CustomAppBar(
        showToolBar: true,
        title: AppTranslate.contactUs.tr(),
        iconPath: isArabic ? AppIcons.arrowRight : AppIcons.arrowLeft,
        onPressed: () => Navigator.pop(context),
      ),
      body: Padding(
        padding: EdgeInsetsDirectional.only(start: 30.w, end: 30.w, top: 30.h),
        child: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                CustomAssetImage(
                  assetName: AppImages.contact,
                  height: 150.h,
                  width: 196.w,
                ),
                SizedBox(height: 48.h),

                CustomContactFormField(
                  hint: AppTranslate.name.tr(),
                  prefixIcon: AppIcons.person,
                  controller: nameController,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return AppTranslate.enterName.tr();
                    }

                    if (value.trim().length < 2) {
                      return AppTranslate.shortName.tr();
                    }

                    return null;
                  },
                ),

                CustomContactFormField(
                  hint: AppTranslate.phoneNumber.tr(),
                  prefixIcon: AppIcons.phoneRed,
                  controller: phoneController,
                  keyboardType: TextInputType.phone,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return AppTranslate.phoneRequired.tr();
                    }

                    if (!RegExp(r'^01[0125][0-9]{8}$').hasMatch(value.trim())) {
                      return AppTranslate.invalidPhone.tr();
                    }

                    return null;
                  },
                ),

                CustomContactFormField(
                  hint: AppTranslate.email.tr(),
                  prefixIcon: AppIcons.mail,
                  controller: mailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return AppTranslate.enterEmail.tr();
                    }

                    if (!RegExp(
                      r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                    ).hasMatch(value.trim())) {
                      return AppTranslate.invalidEmail.tr();
                    }

                    return null;
                  },
                ),

                CustomContactFormField(
                  hint: AppTranslate.messageTitle.tr(),
                  prefixIcon: AppIcons.save,
                  controller: titleController,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return AppTranslate.enterMessageTitle.tr();
                    }

                    return null;
                  },
                ),

                Container(
                  height: 250.h,
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: AppColors.grayLight),
                    ),
                  ),
                  child: CustomContactFormField(
                    maxLines: 8,
                    boxHeight: 16.h,
                    hint: AppTranslate.message.tr(),
                    prefixIcon: AppIcons.message,
                    controller: messageController,
                    showUnderline: false,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return AppTranslate.writeMessage.tr();
                      }

                      return null;
                    },
                  ),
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
            title: AppTranslate.send.tr(),
            bg: AppColors.red,
            onTap: () async {
              if (!formKey.currentState!.validate()) return;

              final success = await ref
                  .read(contactUsProvider.notifier)
                  .contactUs(
                    name: nameController.text.trim(),
                    phone: phoneController.text.trim(),
                    email: mailController.text.trim(),
                    subject: titleController.text.trim(),
                    message: messageController.text.trim(),
                  );

              if (!context.mounted) return;

              if (success) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(AppTranslate.sentSuccessfully.tr())),
                );

                Navigator.pop(context);
              }
            },
          ),
        ),
      ),
    );
  }
}
