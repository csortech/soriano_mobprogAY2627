import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'custom_text.dart';

class ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onPressed;
  final Color? color;

  const ActionButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onPressed,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final Color buttonColor = color ?? Colors.grey[700]!;

    return TextButton.icon(
      onPressed: onPressed,
      icon: Icon(
        icon,
        color: buttonColor,
        size: ScreenUtil().setSp(18),
      ),
      label: CustomText(
        text: label,
        fontSize: ScreenUtil().setSp(12),
        fontWeight: FontWeight.w600,
        color: buttonColor,
      ),
    );
  }
}