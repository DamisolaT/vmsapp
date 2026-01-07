import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/appbar/appbar.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/button/button.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/text/text.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/textfield/text_field.dart';
import 'package:vmsmobileapplication/features/authentication/verify_otp_screen.dart';
import 'package:vmsmobileapplication/routes/router.dart';
import 'package:vmsmobileapplication/utils/constants/colors.dart';
import 'package:vmsmobileapplication/utils/extensions/layout_extensions.dart';
import 'package:vmsmobileapplication/utils/validators/validator.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _emailController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();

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
                    text: 'Forgot your password?',
                    fontSize: 32,
                    fontWeight: FontWeight.w400,
                    color: AppColors.black,
                  ),
                  8.sh,
                  CustomText(
                    text:
                        'Enter the email linked to your account and we\'ll send you a verification code.',
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: const Color(0x80000000),
                  ),
                  16.sh,
                  CustomBorderedTextFormField(
                    title: '',
                    hintText: "Enter email address",
                    validator: FormValidator.validateEmail,
                    prefixIcon: Icon(Icons.email_outlined),
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(
                        RegExp(r'[a-zA-Z@._-]'),
                      ),
                    ],
                    controller: _emailController,
                  ),
                  300.sh,
                  AppButton(
                    text: 'Send OTP',
                    color: AppColors.app,
                    onPressed: () {
                      navigateToPage(context, VerifyOtpScreen());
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
