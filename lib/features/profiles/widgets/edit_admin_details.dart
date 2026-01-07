import 'package:flutter/material.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/appbar/appbar.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/button/button.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/text/text.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/textfield/text_field.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/drawer.dart';
import 'package:vmsmobileapplication/features/profiles/widgets/admin_details.dart';

import 'package:vmsmobileapplication/routes/router.dart';
import 'package:vmsmobileapplication/utils/constants/colors.dart';
import 'package:vmsmobileapplication/utils/extensions/layout_extensions.dart';

class EditAdminDetails extends StatefulWidget {
  const EditAdminDetails({super.key});

  @override
  State<EditAdminDetails> createState() => _EditAdminDetailsState();
}

class _EditAdminDetailsState extends State<EditAdminDetails> {
  final TextEditingController firstName = TextEditingController();
  final TextEditingController lastName = TextEditingController();
  final TextEditingController email = TextEditingController();
  final TextEditingController phone = TextEditingController();

  String? selectedBranch;
  String? selectedGender;

  final List<String> genders = ["Male", "Female"];

  @override
  void dispose() {
    firstName.dispose();
    lastName.dispose();
    email.dispose();
    phone.dispose();
    super.dispose();
  }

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
                    text: 'Edit Admin Details',
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: AppColors.black,
                  ),
                ],
              ),
              24.sh,

              // First Name
              CustomBorderedTextFormField(
                title: "",
                hintText: "John Doe",
                prefixIcon: const Icon(Icons.edit),
                controller: firstName,
              ),
              16.sh,
              // Gender Dropdown
              CustomDropdownBorderedField(
                hintText: "Ikoyi",
                value: selectedGender,
                items: genders,
                prefixIcon: const Icon(Icons.branding_watermark),
                onChanged: (value) {
                  setState(() => selectedGender = value);
                },
              ),

              16.sh,
              CustomDropdownBorderedField(
                hintText: "Super Admin",
                value: selectedGender,
                items: genders,
                prefixIcon: const Icon(Icons.branding_watermark),
                onChanged: (value) {
                  setState(() => selectedGender = value);
                },
              ),
              16.sh,
              CustomDropdownBorderedField(
                hintText: "Active",
                value: selectedGender,
                items: genders,
                prefixIcon: const Icon(Icons.branding_watermark),
                onChanged: (value) {
                  setState(() => selectedGender = value);
                },
              ),
              16.sh,
              CustomDropdownBorderedField(
                hintText: "HR",
                value: selectedGender,
                items: genders,
                prefixIcon: const Icon(Icons.branding_watermark),
                onChanged: (value) {
                  setState(() => selectedGender = value);
                },
              ),

              40.sh,

              // Create Button
              AppButton(
                text: 'Save',
                color: AppColors.app,
                onPressed: () {
                  navigateToPage(context, AdminDetails());
                },
                textStyle: TextStyle(color: AppColors.white, fontSize: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
