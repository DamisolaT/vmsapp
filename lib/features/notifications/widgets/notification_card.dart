import 'package:flutter/material.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/text/text.dart';
import 'package:vmsmobileapplication/utils/constants/colors.dart';
import 'package:vmsmobileapplication/utils/extensions/layout_extensions.dart';

class NotificationCard extends StatelessWidget {
  const NotificationCard({
    super.key, this.onTap,
  });
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 358.w,
        
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(8)
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 0, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                Row(
                  children: [
                    Icon(Icons.lock_clock),
                     8.sw,
                CustomText(
                  text: 'Upcoming Meeting Reminder',
                 fontSize: 16,color: AppColors.black,),
                 
                  ],
                ),
                Icon(Icons.circle,color: AppColors.app,size: 8,),
               
              ],),
              CustomText(
                text: 'Your meeting ‘Weekly Standup’ is scheduled for today at 10:00 AM in Room A-12.',
                fontSize: 16,
                fontWeight: FontWeight.w400,
                color: AppColors.black,
                ),
                8.sh,
                CustomText(
                text: '15 mins ago',
                fontSize: 16,
                fontWeight: FontWeight.w400,
                color: AppColors.grey,
                )
            ],
          ),
        ),
      ),
    );
  }
}
