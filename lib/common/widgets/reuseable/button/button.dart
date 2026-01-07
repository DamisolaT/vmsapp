import 'package:flutter/material.dart';

class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final double height;
  final Color? color;
  final TextStyle textStyle;
  final BorderRadiusGeometry borderRadius;
  final BuildContext? context; // Optional context
  final bool status; // Loading indicator flag

  const AppButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.height = 45,
    this.color,
    required this.textStyle,
    this.borderRadius = const BorderRadius.all(Radius.circular(6)),
    this.context,
    this.status = false, // Default: not loading
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: double.infinity,
      child: ElevatedButton(
        onPressed: status ? null : onPressed, // Disable when loading
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: textStyle.color,
          shape: RoundedRectangleBorder(
            borderRadius: borderRadius,
          ),
        ),
        child: status
            ? Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    height: 18,
                    width: 18,
                    child: CircularProgressIndicator(
                      color: textStyle.color,
                      strokeWidth: 2,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    "Please wait...",
                    style: textStyle,
                  ),
                ],
              )
            : Text(
                text,
                style: textStyle,
              ),
      ),
    );
  }
}
