import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rahhal/controllers/guide_controller.dart';
import 'package:rahhal/core/theme/app_theme.dart';
import 'package:rahhal/models/guide.dart';
import 'package:rahhal/widgets/app_page_scaffold.dart';
import 'package:rahhal/widgets/surface_card.dart';

class GuideView extends StatelessWidget {
  const GuideView({super.key});

  @override
  Widget build(BuildContext context) {
    final sections = context.watch<GuideController>().sections;
    return AppPageScaffold(
      title: 'Travel guide',
      children: [
        Text(
          'Everything worth knowing before and during your trip to Jordan.',
          style: context.body,
        ),
        SizedBox(height: 4.5.w),
        for (final s in sections) _SectionCard(section: s),
      ],
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.section});

  final GuideSection section;

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      margin: EdgeInsetsDirectional.only(bottom: 3.7.w),
      padding: EdgeInsets.zero,
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: EdgeInsetsDirectional.symmetric(horizontal: 4.6.w, vertical: 1.w),
          childrenPadding: EdgeInsetsDirectional.fromSTEB(4.6.w, 0, 4.6.w, 4.1.w),
          expandedCrossAxisAlignment: CrossAxisAlignment.start,
          leading: Container(
            width: 10.8.w,
            height: 10.8.w,
            decoration: BoxDecoration(
              color: section.color.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(3.6.w),
            ),
            child: Icon(section.icon, color: section.color, size: 16.2.sp),
          ),
          title: Text(section.title, style: context.title),
          subtitle: Text('${section.tips.length} tips', style: context.caption),
          children: [
            for (final tip in section.tips)
              Padding(
                padding: EdgeInsetsDirectional.only(bottom: 3.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tip.title,
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        color: section.color,
                      ),
                    ),
                    SizedBox(height: 0.8.w),
                    Text(tip.body, style: context.body),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
