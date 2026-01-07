import 'package:flutter/material.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/appbar/appbar.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/button/button.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/text/text.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/textfield/text_field.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/drawer.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/dialogue_box.dart';
import 'package:vmsmobileapplication/features/meetings/widgets/meeting_schedule_form.dart';
import 'package:vmsmobileapplication/routes/router.dart';
import 'package:vmsmobileapplication/utils/constants/colors.dart';
import 'package:vmsmobileapplication/utils/extensions/layout_extensions.dart';

class CreateVisitorForm extends StatefulWidget {
  const CreateVisitorForm({super.key});

  @override
  State<CreateVisitorForm> createState() => _CreateVisitorFormState();
}

class _CreateVisitorFormState extends State<CreateVisitorForm> {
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
                    text: 'Create a Visitor',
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
                hintText: "Enter First Name",
                prefixIcon: const Icon(Icons.edit),
                controller: firstName,
              ),
              16.sh,

              // Last Name
              CustomBorderedTextFormField(
                title: "",
                hintText: "Enter Last Name",
                prefixIcon: const Icon(Icons.edit),
                controller: lastName,
              ),
              16.sh,

              // Email
              CustomBorderedTextFormField(
                title: "",
                hintText: "Enter Email",
                prefixIcon: const Icon(Icons.email),
                controller: email,
              ),
              16.sh,

              // Phone
              CustomBorderedTextFormField(
                title: "",
                hintText: "Enter Phone Number",
                prefixIcon: const Icon(Icons.call),
                controller: phone,
              ),
              16.sh,

              // Gender Dropdown
              CustomDropdownBorderedField(
                hintText: "Select Gender *",
                value: selectedGender,
                items: genders,
                prefixIcon: const Icon(Icons.person),
                onChanged: (value) {
                  setState(() => selectedGender = value);
                },
              ),

              40.sh,

              // Create Button
              AppButton(
                text: 'Create',
                color: AppColors.app,
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) {
                      return DialogueBox(
                        title: "Visitor Created",
                        message: "Visitor account has been created.",
                        onClose: () {
                          Navigator.of(context).pop();
                        },
                        primaryButtonText: "Close",
                        onPrimaryPressed: () {
                          navigateToPage(context, MeetingScheduleForm());
                        },
                      );
                    },
                  );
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
