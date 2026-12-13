import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';

/// One consistent way to show short confirmations across the app.
class AppSnack {
  AppSnack._();

  static void show(BuildContext context, String message, {IconData? icon}) {
    final messenger = ScaffoldMessenger.of(context);
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          duration: const Duration(milliseconds: 2200),
          margin: EdgeInsetsDirectional.fromSTEB(5.1.w, 0, 5.1.w, 25.5.w),
          content: Row(
            children: [
              if (icon != null) ...[
                Icon(icon, size: 15.4.sp, color: const Color(0xFFE0A458)),
                SizedBox(width: 2.6.w),
              ],
              Expanded(child: Text(message)),
            ],
          ),
        ),
      );
  }
}
