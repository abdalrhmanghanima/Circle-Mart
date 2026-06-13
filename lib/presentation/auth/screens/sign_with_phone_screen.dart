import 'package:circle_mart_app/core/utils/app_colors.dart';
import 'package:circle_mart_app/core/utils/app_icons.dart';
import 'package:circle_mart_app/presentation/auth/widgets/custom_button.dart';
import 'package:circle_mart_app/presentation/auth/widgets/custom_text_form_field.dart';
import 'package:circle_mart_app/presentation/auth/widgets/otp_bottom_sheet.dart';
import 'package:circle_mart_app/presentation/shared/custom_app_bar.dart';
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
      appBar: CustomAppBar(
        iconPath: AppIcons.arrowRight,
        onPressed: () => Navigator.pop(context),
      ),
      body: Padding(
        padding: const EdgeInsetsDirectional.only(start: 16, end: 16),
        child: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: SvgPicture.asset(
                    AppIcons.closedLogo,
                    height: 45,
                    width: 45,
                  ),
                ),
                SizedBox(height: 22),
                Center(
                  child: SvgPicture.asset(
                    AppIcons.circleText,
                    height: 50,
                    width: 50,
                  ),
                ),
                SizedBox(height: 8),
                Center(
                  child: Text(
                    "Your Pucket Supermarket",
                    style: TextStyle(
                      color: AppColors.black,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                SizedBox(height: 60),
                Text(
                  "اهلا بك ..!",
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w600,
                    color: AppColors.gray,
                  ),
                ),
                Text(
                  "سجل الدخول في التطبيق و اطلب الآن ..",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.gray,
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
                      textDirection: Directionality.of(context),
                      children: [
                        Text(countryFlag, style: const TextStyle(fontSize: 30)),
                        const SizedBox(width: 8),
                        Text(
                          countryName,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const Spacer(),
                        SvgPicture.asset(AppIcons.arrowDown),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 16),
                CustomTextFormField(
                  controller: phoneController,
                  readOnly: false,
                  hintText: "رقم الجوال",
                  textAlign: TextAlign.start,
                  prefixIcon: Padding(
                    padding: const EdgeInsetsDirectional.only(
                      start: 15,
                      top: 10,
                      bottom: 10,
                      end: 8,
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
          alignment: AlignmentDirectional.bottomEnd,
          child: SvgPicture.asset(AppIcons.cutLogoGray),
        ),
      ),
    );
  }
}
