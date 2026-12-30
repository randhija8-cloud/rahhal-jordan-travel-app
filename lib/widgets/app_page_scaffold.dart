import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rahhal/core/theme/app_theme.dart';
import 'package:rahhal/widgets/circle_icon_button.dart';
import 'package:rahhal/core/routes/app_routes.dart';

/// Shared page frame: back button, centered title and a scrolling body.
class AppPageScaffold extends StatelessWidget {
  const AppPageScaffold({
    super.key,
    required this.title,
    required this.children,
    this.trailing,
    this.bottom,
    this.padding,
  });

  final String title;
  final List<Widget> children;

  /// Optional widget on the right side of the header (max 44 px wide).
  final Widget? trailing;

  /// Optional widget pinned below the scrolling content.
  final Widget? bottom;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final padding = this.padding ?? EdgeInsetsDirectional.fromSTEB(6.2.w, 3.w, 6.2.w, 10.2.w);
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                physics: const BouncingScrollPhysics(),
                padding: padding,
                children: [
                  Row(
                    children: [
                      CircleIconButton(
                        icon: Icons.arrow_back_rounded,
                        tooltip: 'Back',
                        onTap: () => Get.back(id: AppRoutes.navId),
                      ),
                      Expanded(
                        child: Text(
                          title,
                          textAlign: TextAlign.center,
                          style: context.title,
                        ),
                      ),
                      SizedBox(width: 11.3.w, child: trailing),
                    ],
                  ),
                  SizedBox(height: 6.1.w),
                  ...children,
                ],
              ),
            ),
            if (bottom != null) bottom!,
          ],
        ),
      ),
    );
  }
}
