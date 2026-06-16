import 'package:circle_mart_app/core/app_theme/app_colors.dart';
import 'package:circle_mart_app/core/extensions/num_extensions.dart';
import 'package:circle_mart_app/core/resources/app_translate.dart';
import 'package:circle_mart_app/core/utils/app_icons.dart';
import 'package:circle_mart_app/core/utils/app_images.dart';
import 'package:circle_mart_app/presentation/components/custom_asset_image/custom_asset_image.dart';
import 'package:circle_mart_app/presentation/settings/widgets/custom_contact_form_field.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../components/custom_app_bar/custom_app_bar.dart';
import '../../components/custom_button/custom_button.dart';

class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key});

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController mailController = TextEditingController();
  final TextEditingController titleController = TextEditingController();
  final TextEditingController messageController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  @override
  void dispose() {
    nameController.dispose();
    mailController.dispose();
    titleController.dispose();
    messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: CustomAppBar(
        showToolBar: true,
        title: (AppTranslate.contactUs).tr(),
        iconPath:isArabic?AppIcons.arrowRight:AppIcons.arrowLeft,
        onPressed: () => Navigator.pop(context),
      ),
      body: Padding(
        padding: const EdgeInsetsDirectional.only(start: 30, end: 30, top: 30),
        child: Form(
          key: formKey,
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
                hint: AppTranslate.email.tr(),
                prefixIcon: AppIcons.mail,
                controller: mailController,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return AppTranslate.enterEmail.tr();
                  }

                  if (!RegExp(
                    r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                  ).hasMatch(value)) {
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
              CustomContactFormField(
                hint: AppTranslate.message.tr(),
                prefixIcon: AppIcons.message,
                controller: messageController,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return AppTranslate.writeMessage.tr();
                  }
                  return null;
                },
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: CustomButton(
            title: AppTranslate.send.tr(),
            bg: AppColors.red,
            onTap: () {
              if (formKey.currentState!.validate()) {}
            },
          ),
        ),
      ),
    );
  }
}
