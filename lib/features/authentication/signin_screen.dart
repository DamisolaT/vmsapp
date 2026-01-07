import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import 'package:vmsmobileapplication/common/widgets/reuseable/appbar/appbar.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/button/button.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/text/text.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/textfield/text_field.dart';
import 'package:vmsmobileapplication/features/authentication/forgot_password_screen.dart';
import 'package:vmsmobileapplication/features/authentication/signup_screen.dart';

import 'package:vmsmobileapplication/provider/authentication/auth_controller.dart';
import 'package:vmsmobileapplication/routes/router.dart';
import 'package:vmsmobileapplication/utils/constants/colors.dart';

import 'package:vmsmobileapplication/utils/extensions/layout_extensions.dart';
import 'package:vmsmobileapplication/utils/validators/validator.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
@override
  void initState() {
    
    super.initState();
  }
  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authController = Provider.of<AuthController>(context);

    return Scaffold(
       backgroundColor: AppColors.white,
      appBar: const CustomAppBar(
        title: '',
        showFilterIcon: false,
        showBackButton: false,
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
              ),
              child: Column(
                children: [
                  40.sh,
                  CustomText(
                    text: 'Welcome!',
                    fontSize: 34,
                    color: AppColors.black,
                    fontWeight: FontWeight.w400,
                  ),
                  8.sh,
                  const CustomText(
                    text: 'Sign in to manage your meetings effortlessly.',
                    fontSize: 16,
                    color: Color(0x80000000),
                    fontWeight: FontWeight.w400,
                  ),
                  40.sh,
                  CustomBorderedTextFormField(
                    title: '',
                    hintText: "Enter email address",
                    validator: FormValidator.validateEmail,
                    prefixIcon: const Icon(Icons.email_outlined),
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(
                        RegExp(r'[a-zA-Z@._-]'),
                      ),
                    ],
                    controller: _emailController,
                  ),
                  24.sh,
                  CustomBorderedTextFormField(
                    title: '',
                    hintText: "Enter your password",
                    validator: (value) => FormValidator.validatePassword(value),
                    prefixIcon: const Icon(Icons.lock_outline),
                    obscureText: true,
                    controller: _passwordController,
                  ),
                  32.sh,

                  authController.isLoading
                      ? const CircularProgressIndicator()
                      : AppButton(
                          text: 'Sign In',
                          color: AppColors.app,
                          textStyle: TextStyle(color: AppColors.white),
                          onPressed: () async {
                            if (_formKey.currentState!.validate()) {
                              authController.loginUser(
                                email: _emailController.text.trim(),
                                password: _passwordController.text.trim(),
                                context: context,
                              );
                            }
                          },
                        ),

                  8.sh,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      GestureDetector(
                        onTap: () {
                          navigateToPage(context, const ForgotPasswordScreen());
                        },
                        child: CustomText(
                          text: 'Forgot your password?',
                          fontSize: 16,
                          color: AppColors.app,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                   16.sh,
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      text: "Dont have an account? ",
                      style: const TextStyle(fontSize: 14, color: Colors.black),
                      children: [
                        TextSpan(
                          text: "Sign Up",
                          style: TextStyle(
                            color: AppColors.app,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              navigateToPage(context, SignUpScreen());
                            },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
