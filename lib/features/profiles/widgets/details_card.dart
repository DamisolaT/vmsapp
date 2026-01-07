
import 'package:flutter/material.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/text/text.dart';
import 'package:vmsmobileapplication/utils/constants/colors.dart';
import 'package:vmsmobileapplication/utils/extensions/layout_extensions.dart';

class DetailsCard extends StatelessWidget {
  const DetailsCard({super.key, required this.icon, required this.title});

  final IconData icon;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: AppColors.black),
        16.sw,
        Expanded(
          child: CustomText(
            text: title, 
            color: AppColors.black, 
            fontSize: 16,
             maxLines: null, 
            textOverflow: TextOverflow.visible,
            ),),

      ],
    );
  }
}
