import 'package:circle_mart_app/core/utils/app_colors.dart';
import 'package:circle_mart_app/core/utils/app_icons.dart';
import 'package:circle_mart_app/presentation/auth/screens/sign_with_phone_screen.dart';
import 'package:circle_mart_app/presentation/auth/widgets/custom_button.dart';
import 'package:circle_mart_app/presentation/auth/widgets/custom_text_field.dart';
import 'package:circle_mart_app/presentation/auth/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController fNameController = TextEditingController();
  final TextEditingController lNameController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  bool isAgreed = false;

  void toggleAgree() {
    setState(() {
      isAgreed = !isAgreed;
    });
  }

  final List<String> cities = [
    'القاهرة',
    'الجيزة',
    'الإسكندرية',
    'المنصورة',
    'طنطا',
    'الزقازيق',
    'أسيوط',
    'الأقصر',
    'أسوان',
    'المنوفية',
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        automaticallyImplyLeading: false,
        actions: [
          Text(
            'انشاء حساب',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: AppColors.black,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 16, left: 14),
            child: SvgPicture.asset(AppIcons.arrowRight),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.only(
              right: 16,
              left: 16,
              top: 20,
              bottom: 30,
            ),
            child: Form(
              key: formKey,
              child: Column(
                children: [
                  Container(
                    height: 124,
                    width: 124,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.grayLight),
                    ),
                    child: Stack(
                      children: [
                        Center(
                          child: SvgPicture.asset(
                            AppIcons.logoGray,
                            width: 50,
                            height: 50,
                          ),
                        ),
                        Positioned(
                          bottom: 3,
                          right: 5,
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
                  Row(
                    children: [
                      Expanded(
                        child: CustomTextField(
                          controller: fNameController,
                          textAlign: TextAlign.center,
                          textInputType: TextInputType.name,
                          // label: 'الاسم الاخير',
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

                      const SizedBox(width: 12),

                      Expanded(
                        child: CustomTextField(
                          controller: lNameController,
                          textAlign: TextAlign.center,
                          textInputType: TextInputType.name,
                          // label: 'الاسم الاول',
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
                    ],
                  ),
                  SizedBox(height: 32),
                  CustomTextFormField(
                    controller: cityController,
                    readOnly: true,
                    hintText: "المدينة",
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "من فضلك اختر مدينة";
                      }
                      return null;
                    },
                    suffixIcon: Padding(
                      padding: const EdgeInsets.only(
                        right: 13,
                        top: 10,
                        bottom: 10,
                        left: 8,
                      ),
                      child: SvgPicture.asset(AppIcons.city),
                    ),
                    prefixIcon: Padding(
                      padding: const EdgeInsets.all(20),
                      child: SvgPicture.asset(AppIcons.arrowDown),
                    ),
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        builder: (_) => ListView(
                          children: cities.map((city) {
                            return ListTile(
                              title: Text(city),
                              onTap: () {
                                setState(() {
                                  cityController.text = city;
                                });
                                Navigator.pop(context);
                              },
                            );
                          }).toList(),
                        ),
                      );
                    },
                  ),
                  SizedBox(height: 32),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      const Text(
                        'مدعو بواسطة مستخدم ؟',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(width: 10),
                      GestureDetector(
                        onTap: toggleAgree,
                        child: Container(
                          width: 25,
                          height: 25,
                          decoration: BoxDecoration(
                            color: isAgreed ? AppColors.red : Colors.white,
                            border: BoxBorder.all(color: AppColors.gray),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: isAgreed
                              ? Padding(
                                  padding: const EdgeInsets.all(3),
                                  child: SvgPicture.asset(
                                    AppIcons.checkWhite,
                                    fit: BoxFit.fitWidth,
                                  ),
                                )
                              : null,
                        ),
                      ),
                    ],
                  ),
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
            text: "تأكيد",
            onPressed: () {
              if (formKey.currentState!.validate()) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SignWithPhoneScreen(),
                  ),
                );
              }
            },
          ),
        ),
      ),
    );
  }
}
