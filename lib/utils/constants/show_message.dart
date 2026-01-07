import 'package:flutter/material.dart';
import 'package:vmsmobileapplication/utils/constants/colors.dart';

void showMessage({
  required BuildContext context,
  String? message,
}) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(
        message ?? 'Something went wrong',
        style: const TextStyle(color: Colors.white),
      ),
      backgroundColor: AppColors.brand,
    ),
  );
}
