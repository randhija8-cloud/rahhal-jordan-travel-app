import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:rahhal/core/theme/app_theme.dart';

class AppSearchField extends StatelessWidget {
  const AppSearchField({
    super.key,
    this.controller,
    this.onChanged,
    this.onTap,
    this.hint = 'Search Petra, Wadi Rum...',
    this.readOnly = false,
  });

  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;
  final String hint;
  final bool readOnly;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 13.9.w,
      decoration: BoxDecoration(
        color: context.cardSurface,
        borderRadius: BorderRadius.circular(4.6.w),
        border: Border.all(color: context.hairline),
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        onTap: onTap,
        readOnly: readOnly,
        style: TextStyle(
          fontWeight: FontWeight.w600,
          color: context.textPrimary,
        ),
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: hint,
          hintStyle: TextStyle(color: context.textMuted),
          prefixIcon: Icon(Icons.search_rounded, color: context.textMuted),
          contentPadding: EdgeInsets.symmetric(vertical: 4.1.w),
        ),
      ),
    );
  }
}
