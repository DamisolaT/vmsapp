import 'package:flutter/material.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/appbar/appbar.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/button/button.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/dialogue_box.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/text/text.dart';

import 'package:vmsmobileapplication/common/widgets/reuseable/drawer.dart';
import 'package:vmsmobileapplication/features/profiles/screens/profiles.dart';
import 'package:vmsmobileapplication/features/profiles/widgets/details_card.dart';
import 'package:vmsmobileapplication/features/profiles/widgets/edit_employee_details.dart';
import 'package:vmsmobileapplication/routes/router.dart';

import 'package:vmsmobileapplication/utils/constants/colors.dart';
import 'package:vmsmobileapplication/utils/extensions/layout_extensions.dart';

class EmployeeDetails extends StatelessWidget {
  const EmployeeDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(backgroundColor: AppColors.white, child: DrawerList()),
      appBar: CustomAppBar(
        title: '',
        showFilterIcon: false,
        showBackButton: false,
        showDrawerIcon: true,
        showNotification: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
           physics: const ClampingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              16.sh,
              Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Icon(Icons.arrow_back),
                  ),
                  16.sw,
                  CustomText(
                    text: 'Employee Details',
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: AppColors.black,
                  ),
                  16.sh,
                ],
              ),
              16.sh,
              Container(
                width: 358.w,
                height: 352.h,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 24, 16, 0),
                  child: Column(
                    children: [
                      DetailsCard(icon: Icons.edit, title: 'John Doe'),

                      32.sh,
                      DetailsCard(icon: Icons.email, title: 'John Doe'),

                      32.sh,
                      DetailsCard(icon: Icons.call, title: '0808080'),

                      32.sh,
                      DetailsCard(icon: Icons.person, title: 'Male'),

                      32.sh,
                      DetailsCard(icon: Icons.camera, title: 'Verraki HQ'),
                      32.sh,
                      DetailsCard(icon: Icons.hd_rounded, title: 'HR'),
                    ],
                  ),
                ),
              ),
              171.sh,
              AppButton(
                text: 'Edit',
                color: AppColors.brand,
                onPressed: () {
                  navigateToPage(context, EditEmployeeDetails());
                },
                textStyle: TextStyle(color: AppColors.white),
              ),
              10.sh,
              AppButton(
                text: 'Delete',
                color: AppColors.app,
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) {
                      return DialogueBox(
                        title: "Delete",
                        message:
                            "Are you sure you want to delete this Employee?",
                        onClose: () {
                          Navigator.of(context).pop();
                        },
                        primaryButtonText: "Delete",
                        onPrimaryPressed: () {
                         navigateToPage(context, ProfilesScreen());
                        },
                      );
                    },
                  );
                },
                textStyle: TextStyle(color: AppColors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
