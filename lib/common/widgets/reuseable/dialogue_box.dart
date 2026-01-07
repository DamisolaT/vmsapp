import 'package:flutter/material.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/button/button.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/text/text.dart';
import 'package:vmsmobileapplication/utils/constants/colors.dart';
import 'package:vmsmobileapplication/utils/extensions/layout_extensions.dart';

class DialogueBox extends StatelessWidget {
  final String title;
  final String message;
  final VoidCallback onClose;

  // Optional new fields
  final IconData? icon;
  final String? subtitle;
  final String? subSubtitle;

  // Optional buttons
  final String? primaryButtonText;
  final VoidCallback? onPrimaryPressed;
  final String? secondaryButtonText;
  final VoidCallback? onSecondaryPressed;

  const DialogueBox({
    super.key,
    required this.title,
    required this.message,
    required this.onClose,
    this.icon,
    this.subtitle,
    this.subSubtitle,
    this.primaryButtonText,
    this.onPrimaryPressed,
    this.secondaryButtonText,
    this.onSecondaryPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      backgroundColor: AppColors.white,
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Header (title + close)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomText(
                  text: title,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.black,
                ),
                GestureDetector(
                  onTap: onClose,
                  child: const Icon(Icons.close, color: Colors.black54),
                ),
              ],
            ),
            16.sh,

            /// Optional Icon + Message
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (icon != null) ...[
                  Icon(icon, color: AppColors.black, size: 22),
                  8.sw,
                ],
                Expanded(
                  child: CustomText(
                    text: message,
                    fontSize: 15,
                    color: AppColors.black,
                    maxLines: null,
                  ),
                ),
              ],
            ),
            12.sh,

            /// Optional Subtitle
            if (subtitle != null)
              CustomText(
                text: subtitle!,
                fontSize: 14,
                color: Colors.black87,
              ),

            /// Optional SubSubtitle
            if (subSubtitle != null) ...[
              4.sh,
              CustomText(
                text: subSubtitle!,
                fontSize: 13,
                color: Colors.grey,
              ),
            ],

            24.sh,

            /// Primary Button (optional)
            if (primaryButtonText != null && onPrimaryPressed != null)
              AppButton(
                text: primaryButtonText!,
                color: AppColors.app,
                onPressed: onPrimaryPressed!,
                textStyle: TextStyle(color: AppColors.white),
              ),

            /// Secondary Button (optional)
            if (secondaryButtonText != null && onSecondaryPressed != null) ...[
              8.sh,
              AppButton(
                text: secondaryButtonText!,
                color: Colors.grey[300]!,
                onPressed: onSecondaryPressed!,
                textStyle: TextStyle(color: AppColors.black),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
