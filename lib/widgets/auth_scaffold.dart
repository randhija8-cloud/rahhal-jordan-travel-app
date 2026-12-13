import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:rahhal/core/theme/app_colors.dart';
import 'package:rahhal/core/theme/app_theme.dart';
import 'package:rahhal/repositories/destination_data_source.dart';
import 'package:rahhal/widgets/destination_image.dart';
import 'package:rahhal/widgets/scene_art.dart';
import 'package:rahhal/models/destination.dart';

/// Shared frame for Login and Sign Up: a cinematic photo on top and a
/// light, comfortable form sheet below.
class AuthScaffold extends StatelessWidget {
  const AuthScaffold({
    super.key,
    required this.title,
    required this.subtitle,
    required this.children,
    this.destinationId = 'petra',
  });

  final String title;
  final String subtitle;
  final List<Widget> children;
  final String destinationId;

  @override
  Widget build(BuildContext context) {
    final destination = DestinationDataSource().findSync(destinationId);
    final sheetColor = context.isDark ? AppColors.night : AppColors.sand;
    return Scaffold(
      backgroundColor: sheetColor,
      body: LayoutBuilder(
        builder: (context, box) {
          final photoHeight = box.maxHeight * 0.36;
          final sheetTop = box.maxHeight * 0.26;
          return Stack(
            children: [
              // Photo + gradient
              SizedBox(
                height: photoHeight,
                width: double.infinity,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    destination == null
                        ? const SceneArt(type: SceneType.petra)
                        : DestinationImage(destination: destination),
                    const DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Color(0x99120F1E), Color(0x22120F1E), Color(0xCC120F1E)],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Form sheet: a Column with an Expanded child always gets a
              // finite height, so the form can never be clipped.
              Column(
                children: [
                  SizedBox(height: sheetTop),
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: sheetColor,
                        borderRadius: BorderRadius.vertical(top: Radius.circular(9.2.w)),
                      ),
                      child: ListView(
                        padding: EdgeInsetsDirectional.fromSTEB(7.2.w, 7.1.w, 7.2.w, 8.2.w),
                        physics: const BouncingScrollPhysics(),
                        children: [
                          Text(title, style: context.h1),
                          SizedBox(height: 1.5.w),
                          Text(subtitle, style: context.body),
                          SizedBox(height: 6.1.w),
                          ...children,
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              // Logo and language switch stay on top of everything.
              SafeArea(
                bottom: false,
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(6.2.w, 3.w, 6.2.w, 0),
                  child: Row(
                    children: [
                      Icon(Icons.explore_rounded, color: Colors.white, size: 21.5.sp),
                      SizedBox(width: 2.1.w),
                      Text(
                        'Rahhal',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16.9.sp,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
