import 'package:flutter/material.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/text/text.dart';
import 'package:vmsmobileapplication/utils/constants/colors.dart';
import 'package:vmsmobileapplication/utils/extensions/layout_extensions.dart';

class MeetingsPlanningCard extends StatelessWidget {
  const MeetingsPlanningCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 358.w,
      
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(width: 1),
        color: Color(0xffF9F9F9),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 24, 16, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(
              text: 'Jan 12, 2025   |   2:00 PM - 3:30 PM",',
              color: AppColors.black,
              fontSize: 12,
              fontWeight: FontWeight.w400,
            ),
             18.sh,
            // Title Row
            Row(
              children: [
                Icon(Icons.calendar_today, size: 18.w, color: Colors.black87),
                SizedBox(width: 8.w),
                Expanded(
                  child: CustomText(
                    text: 'Quarterly Sales Planning',
                    color: AppColors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
           16.sh,
        
            // Participants
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.group, size: 18.w, color: Colors.red),
                SizedBox(width: 8.w),
                Expanded(
                  child: Wrap(
                    spacing: 8.w,
                    runSpacing: 4.h,
                    children: [
                      _participantChip("JD", "John Doe"),
                      _participantChip("JS", "Jane Smith"),
                      _participantChip("EX", "Sam Idowu"),
                      _participantChip("EX", "Tunde Bello"),
                      8.sh,
                      CustomText(
                        text: '+3 more',
                        color: AppColors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            16.sh,
        
            // Location
            Row(
              children: [
                Icon(Icons.location_on, size: 18.w, color: Colors.red),
                SizedBox(width: 8.w),
                CustomText(
                  text: 'Board Room',
                  color: AppColors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Custom Participant Chip
  Widget _participantChip(String initials, String name) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          height: 24.h,
          width: 24.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(360),
            color: const Color(0xFF0E1E14).withOpacity(0.08),
          ),
          child: Center(
            child: CustomText(
              text: initials,
              fontSize: 10,
              color: AppColors.black,
            ),
          ),
        ),
        SizedBox(width: 4.w),
        CustomText(
          text: name,
          color: AppColors.black,
          fontSize: 16,
          fontWeight: FontWeight.w400,
        ),
      ],
    );
  }
}
