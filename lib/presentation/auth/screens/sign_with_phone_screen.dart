import 'package:circle_mart_app/core/utils/app_colors.dart';
import 'package:circle_mart_app/core/utils/app_icons.dart';
import 'package:circle_mart_app/presentation/auth/widgets/custom_button.dart';
import 'package:circle_mart_app/presentation/auth/widgets/custom_text_form_field.dart';
import 'package:circle_mart_app/presentation/auth/widgets/otp_bottom_sheet.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SignWithPhoneScreen extends StatefulWidget {
  const SignWithPhoneScreen({super.key});

  @override
  State<SignWithPhoneScreen> createState() => _SignWithPhoneScreenState();
}

class _SignWithPhoneScreenState extends State<SignWithPhoneScreen> {
  final TextEditingController phoneController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  String countryName = 'مصر';
  String countryFlag = '🇪🇬';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        automaticallyImplyLeading: false,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16, left: 14),
            child: InkWell(
              onTap: () => Navigator.pop(context),
              child: SvgPicture.asset(AppIcons.arrowRight),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 16, right: 16),
        child: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SvgPicture.asset(AppIcons.closedLogo, height: 45, width: 45),
                SizedBox(height: 22),
                SvgPicture.asset(AppIcons.circleText, height: 50, width: 50),
                SizedBox(height: 8),
                Text(
                  "Your Pucket Supermarket",
                  style: TextStyle(
                    color: AppColors.black,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 60),
                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    "اهلا بك ..!",
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w600,
                      color: AppColors.gray,
                    ),
                    textDirection: TextDirection.rtl,
                  ),
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    "سجل الدخول في التطبيق و اطلب الآن ..",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.gray,
                    ),
                    textDirection: TextDirection.rtl,
                  ),
                ),
                SizedBox(height: 25),
                InkWell(
                  onTap: () {
                    showCountryPicker(
                      context: context,
                      showPhoneCode: false,
                      countryListTheme: const CountryListThemeData(
                        bottomSheetHeight: 500,
                      ),
                      onSelect: (Country country) {
                        setState(() {
                          countryFlag = country.flagEmoji;
                          countryName = country.name;
                        });
                      },
                    );
                  },
                  child: Container(
                    height: 65,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.lightGray),
                      borderRadius: BorderRadius.circular(8),
                      color: AppColors.lightGray,
                    ),
                    child: Row(
                      children: [
                        SvgPicture.asset(AppIcons.arrowDown),
                        const Spacer(),
                        Text(
                          countryName,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(countryFlag, style: const TextStyle(fontSize: 30)),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 16),
                CustomTextFormField(
                  controller: phoneController,
                  readOnly: false,
                  hintText: "رقم الجوال",
                  suffixIcon: Padding(
                    padding: const EdgeInsets.only(
                      right: 15,
                      top: 10,
                      bottom: 10,
                      left: 8,
                    ),
                    child: SvgPicture.asset(AppIcons.phone),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "رقم الجوال مطلوب";
                    }

                    if (!RegExp(r'^\d+$').hasMatch(value)) {
                      return "رقم الجوال يجب أن يحتوي على أرقام فقط";
                    }

                    if (value.length < 10) {
                      return "ادخل رقم جوال صحيح";
                    }

                    return null;
                  },
                ),
                SizedBox(height: 24),
                CustomButton(
                  text: "دخول",
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                        builder: (context) {
                          return OtpBottomSheet(phone: phoneController.text);
                        },
                      );
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: SizedBox(
        height: 95,
        child: Align(
          alignment: Alignment.bottomLeft,
          child: SvgPicture.asset(AppIcons.cutLogoGray),
        ),
      ),
    );
  }
}
