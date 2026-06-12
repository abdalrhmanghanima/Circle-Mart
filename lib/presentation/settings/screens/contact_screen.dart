import 'package:circle_mart_app/core/utils/app_colors.dart';
import 'package:circle_mart_app/core/utils/app_icons.dart';
import 'package:circle_mart_app/core/utils/app_images.dart';
import 'package:circle_mart_app/presentation/auth/widgets/custom_button.dart';
import 'package:circle_mart_app/presentation/settings/widgets/custom_contact_form_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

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
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        automaticallyImplyLeading: false,
        actions: [
          Text(
            'تواصل معنا',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: AppColors.black,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 16, left: 14),
            child: InkWell(
              onTap: () {
                Navigator.pop(context);
              },
              child: SvgPicture.asset(AppIcons.arrowRight),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.only(right: 30, left: 30, top: 30),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              Image.asset(AppImages.contact),
              SizedBox(height: 50),
              Directionality(
                textDirection: TextDirection.rtl,
                child: CustomContactFormField(
                  hint: "الاسم",
                  prefixIcon: AppIcons.person,
                  controller: nameController,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'ادخل الاسم';
                    }
                    if (value.trim().length < 2) {
                      return 'الاسم قصير جدا';
                    }
                    return null;
                  },
                ),
              ),
              Directionality(
                textDirection: TextDirection.rtl,
                child: CustomContactFormField(
                  hint: "البريد الالكتروني",
                  prefixIcon: AppIcons.mail,
                  controller: mailController,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'ادخل البريد الالكتروني';
                    }

                    if (!RegExp(
                      r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                    ).hasMatch(value)) {
                      return 'البريد الالكتروني غير صحيح';
                    }

                    return null;
                  },
                ),
              ),
              Directionality(
                textDirection: TextDirection.rtl,
                child: CustomContactFormField(
                  hint: "عنوان الرسالة",
                  prefixIcon: AppIcons.save,
                  controller: titleController,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'ادخل عنوان الرسالة';
                    }
                    return null;
                  },
                ),
              ),
              Directionality(
                textDirection: TextDirection.rtl,
                child: CustomContactFormField(
                  hint: "الرسالة",
                  prefixIcon: AppIcons.message,
                  controller: messageController,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'اكتب الرسالة';
                    }
                    return null;
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: CustomButton(
            text: "ارسال",
            onPressed: () {
              if (formKey.currentState!.validate()) {}
            },
          ),
        ),
      ),
    );
  }
}
