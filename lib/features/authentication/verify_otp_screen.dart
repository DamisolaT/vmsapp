import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/appbar/appbar.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/button/button.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/text/text.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/textfield/text_field.dart';
import 'package:vmsmobileapplication/features/authentication/set_new_password_screen.dart';
import 'package:vmsmobileapplication/routes/router.dart';
import 'package:vmsmobileapplication/utils/constants/app_asset.dart';
import 'package:vmsmobileapplication/utils/constants/colors.dart';
import 'package:vmsmobileapplication/utils/extensions/layout_extensions.dart';
import 'package:vmsmobileapplication/utils/validators/validator.dart';

class VerifyOtpScreen extends StatefulWidget {
  const VerifyOtpScreen({super.key});

  @override
  State<VerifyOtpScreen> createState() => _VerifyOtpScreenState();
}

class _VerifyOtpScreenState extends State<VerifyOtpScreen> {
  final _otpController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _otpController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       backgroundColor: AppColors.white,
      appBar: CustomAppBar(
        title: '',
        showFilterIcon: false,
        showBackButton: false,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
               physics: const ClampingScrollPhysics(),
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  40.sh,
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Icon(Icons.arrow_back),
                  ),
                  16.sh,
                  CustomText(
                    text: 'Verify your email',
                    fontSize: 32,
                    fontWeight: FontWeight.w400,
                    color: AppColors.black,
                  ),
                  8.sh,
                  CustomText(
                    text:
                        'Enter the 6-digit code sent to your inbox to continue resetting your password.',
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: const Color(0x80000000),
                  ),
                  16.sh,
                  CustomBorderedTextFormField(
                    title: '',
                    hintText: "Enter OTP *",
                    validator: FormValidator.validateOtp,

                    prefixIcon: Image.asset(AppAssets.verify),
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    controller: _otpController,
                  ),
                  300.sh,
                  AppButton(
                    text: 'Verify Email',
                    color: AppColors.app,
                    onPressed: () {
                      navigateToPage(context, SetNewPasswordScreen());
                    },
                    textStyle: TextStyle(color: AppColors.white),
                  ),
                  40.sh,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
