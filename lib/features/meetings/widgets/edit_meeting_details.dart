import 'package:flutter/material.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/appbar/appbar.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/button/button.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/text/text.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/textfield/text_field.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/drawer.dart';

import 'package:vmsmobileapplication/features/meetings/widgets/meeting_details.dart';

import 'package:vmsmobileapplication/routes/router.dart';
import 'package:vmsmobileapplication/utils/constants/colors.dart';
import 'package:vmsmobileapplication/utils/extensions/layout_extensions.dart';

class EditMeetingDetails extends StatefulWidget {
  const EditMeetingDetails({super.key});

  @override
  State<EditMeetingDetails> createState() => _EditMeetingDetailsState();
}

class _EditMeetingDetailsState extends State<EditMeetingDetails> {
  final TextEditingController meetingTitle = TextEditingController();
  final TextEditingController agenda = TextEditingController();
  final TextEditingController visitors = TextEditingController();
  final TextEditingController participants = TextEditingController();

  String? selectedDate;
  String? startTime;
  String? endTime;
  String? selectedRoom;

  final List<String> rooms = ["Board Room", "Conference Hall", "Training Room"];

  @override
  void dispose() {
    meetingTitle.dispose();
    agenda.dispose();
    visitors.dispose();
    participants.dispose();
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
                    text: 'Edit Meeting Details',
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: AppColors.black,
                  ),
                ],
              ),
              16.sh,

              /// Meeting Title
              CustomBorderedTextFormField(
                hintText: "Meeting title *",
                prefixIcon: const Icon(Icons.edit),
                controller: meetingTitle,
                title: '',
              ),
              16.sh,

              /// Agenda
              CustomBorderedTextFormField(
                hintText: "Add Agenda *",
                prefixIcon: Padding(
                  padding: EdgeInsets.only(bottom: 16),
                  child: Icon(Icons.note, color: Colors.grey, size: 18),
                ),
                controller: agenda,
                title: '',
                maxLines: 2,
              ),
              16.sh,

              /// Select Date
              CustomBorderedTextFormField(
                hintText: "Select date *",
                prefixIcon: const Icon(Icons.calendar_today),
                controller: TextEditingController(),
                title: '',
              ),
              16.sh,

              /// Start & End Time (Row)
              Row(
                children: [
                  Expanded(
                    child: CustomBorderedTextFormField(
                      hintText: "Start time *",
                      prefixIcon: const Icon(Icons.access_time),
                      controller: TextEditingController(),
                      title: '',
                    ),
                  ),
                  16.sw,
                  Expanded(
                    child: CustomBorderedTextFormField(
                      hintText: "End time *",
                      prefixIcon: const Icon(Icons.access_time),
                      controller: TextEditingController(),
                      title: '',
                    ),
                  ),
                ],
              ),
              16.sh,

              /// Meeting Room Dropdown
              CustomDropdownBorderedField(
                hintText: "Board Room",
                value: selectedRoom,
                items: rooms,
                prefixIcon: const Icon(Icons.location_on),
                onChanged: (value) {
                  setState(() => selectedRoom = value);
                },
              ),
              16.sh,

              /// Visitors
              CustomBorderedTextFormField(
                hintText: "John Doe*",
                prefixIcon: const Icon(Icons.person_add),
                controller: visitors,
                title: '',
              ),
              16.sh,

              /// Participants
              CustomBorderedTextFormField(
                hintText: "John Doe*",
                prefixIcon: const Icon(Icons.group),
                controller: participants,
                title: '',
              ),

              40.sh,

              /// Create Visitor Button
              AppButton(
                text: 'Save',
                color: AppColors.app,
                onPressed: () {
                  navigateToPage(context, MeetingDetails());
                },
                textStyle: TextStyle(color: AppColors.white, fontSize: 16),
              ),
              8.sh,

              40.sh,
            ],
          ),
        ),
      ),
    );
  }
}
