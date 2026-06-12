import 'package:circle_mart_app/core/utils/app_colors.dart';
import 'package:circle_mart_app/core/utils/app_icons.dart';
import 'package:circle_mart_app/core/utils/app_images.dart';
import 'package:circle_mart_app/presentation/auth/widgets/custom_button.dart';
import 'package:circle_mart_app/presentation/auth/widgets/custom_name_form_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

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
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        automaticallyImplyLeading: false,
        actions: [
          Text(
            'تعديل الحساب',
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
        padding: const EdgeInsets.only(
          right: 16,
          left: 16,
          top: 30,
          bottom: 30,
        ),
        child: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  height: 115,
                  width: 115,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.red, width: 1),
                  ),
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(18),
                        child: Image.asset(
                          AppImages.user,
                          width: double.infinity,
                          height: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Positioned(
                        bottom: 5,
                        right: 4,
                        child: InkWell(
                          onTap: () {},
                          child: SvgPicture.asset(
                            AppIcons.addRed,
                            height: 22,
                            width: 22,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 32),
                Directionality(
                  textDirection: TextDirection.rtl,
                  child: Row(
                    children: [
                      Expanded(
                        child: CustomNameFormField(
                          controller: lNameController,
                          textAlign: TextAlign.center,
                          textInputType: TextInputType.name,
                          hintText: 'الاسم الاول',
                          horizontal: 8,
                          vertical: 20,

                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return "الاسم الأول مطلوب";
                            }

                            if (value.trim().length < 2) {
                              return "ادخل اسم أول صحيح";
                            }

                            return null;
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: CustomNameFormField(
                          controller: fNameController,
                          textAlign: TextAlign.center,
                          textInputType: TextInputType.name,
                          hintText: 'الاسم الاخير',
                          horizontal: 8,
                          vertical: 20,

                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return "الاسم الأخير مطلوب";
                            }

                            if (value.trim().length < 2) {
                              return "ادخل اسم أخير صحيح";
                            }

                            return null;
                          },
                        ),
                      ),
                    ],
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
            text: "تأكيد",
            onPressed: () {
              if (formKey.currentState!.validate()) {}
            },
          ),
        ),
      ),
    );
  }
}
