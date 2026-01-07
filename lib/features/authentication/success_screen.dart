import 'package:flutter/material.dart';

import 'package:vmsmobileapplication/common/widgets/reuseable/appbar/appbar.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/button/button.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/text/text.dart';
import 'package:vmsmobileapplication/features/authentication/signin_screen.dart';
import 'package:vmsmobileapplication/routes/router.dart';
import 'package:vmsmobileapplication/utils/constants/app_asset.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:vmsmobileapplication/utils/constants/colors.dart';
import 'package:vmsmobileapplication/utils/extensions/layout_extensions.dart';

class SuccessScreen extends StatefulWidget {
  const SuccessScreen({super.key});

  @override
  State<SuccessScreen> createState() => _SuccessScreenState();
}

class _SuccessScreenState extends State<SuccessScreen> {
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
          padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 16),
          child: SingleChildScrollView(
             physics: const ClampingScrollPhysics(),
            child: Column(
              mainAxisSize: MainAxisSize.min, 
              children: [
                32.sh,
                Container(
                  height: 384.5,
                  width: 358,
                  decoration: BoxDecoration(
                    
                  ),
                  child: Column(
                    children: [
                        SvgPicture.asset(
                  AppAssets.successSvg,
                  height: 128,
                  width: 128,
                ),
                16.sh,
                CustomText(
                  text: 'Success!',
                  fontSize: 32,
                  fontWeight: FontWeight.w400,
                  color: AppColors.black,
                ),
                16.sh,
                CustomText(
                  text: 'Your Password has been changed \nsuccessfully.',
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: const Color(0x80000000),
                  textAlign: TextAlign.center,
                ),
                    ],
                  ),
                ),
                187.5.sh,
                AppButton(
                      text: 'Sign In',
                      color: AppColors.app,
                      onPressed: () {
                        navigateToPage(context, SignInScreen());
                      },
                      textStyle: TextStyle(color: AppColors.white),
                    ),
                    40.sh,
               
               
              ],
            ),
          ),
        ),
      ),
    );
  }
}
