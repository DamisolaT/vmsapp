import 'package:flutter/material.dart';

import 'package:vmsmobileapplication/common/widgets/reuseable/appbar/appbar.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/button/button.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/text/text.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/textfield/text_field.dart';


import 'package:vmsmobileapplication/utils/constants/colors.dart';
import 'package:vmsmobileapplication/utils/extensions/layout_extensions.dart';
import 'package:vmsmobileapplication/utils/validators/validator.dart';

class SetNewPasswordScreen extends StatefulWidget {
  const SetNewPasswordScreen({super.key});

  @override
  State<SetNewPasswordScreen> createState() => _SetNewPasswordScreenState();
}

class _SetNewPasswordScreenState extends State<SetNewPasswordScreen> {
  final _passwordController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _passwordController.dispose();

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
                    text: 'Set a new password',
                    fontSize: 32,
                    fontWeight: FontWeight.w400,
                    color: AppColors.black,
                  ),
                  8.sh,
                  CustomText(
                    text:
                        'Choose a strong, secure password to protect your account.',
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: const Color(0x80000000),
                  ),
                  16.sh,

                  CustomBorderedTextFormField(
                    title: '',
                    hintText: "Enter your password",
                    validator: (value) => FormValidator.validatePassword(value),
                    prefixIcon: Icon(Icons.lock_outline),
                    obscureText: true,
                    controller: _passwordController,
                  ),
                  24.sh,
                  CustomBorderedTextFormField(
                    title: '',
                    hintText: "Re-enter your password",
                    validator: (value) => FormValidator.validatePassword(value),
                    prefixIcon: Icon(Icons.lock_outline),
                    obscureText: true,
                    controller: _passwordController,
                  ),
                  300.sh,
                  AppButton(
                    text: 'Change Password',
                    color: AppColors.app,
                    onPressed: () {
                    //  navigateToPage(context, SuccessScreen());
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
