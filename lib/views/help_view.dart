import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rahhal/controllers/guide_controller.dart';
import 'package:rahhal/core/theme/app_theme.dart';
import 'package:rahhal/widgets/app_page_scaffold.dart';
import 'package:rahhal/widgets/app_search_field.dart';
import 'package:rahhal/widgets/empty_state.dart';
import 'package:rahhal/widgets/surface_card.dart';

class HelpView extends StatelessWidget {
  const HelpView({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.watch<GuideController>();
    final faqs = c.faqs;
    return AppPageScaffold(
      title: 'Help center',
      children: [
        AppSearchField(
          hint: 'Search help',
          onChanged: context.read<GuideController>().searchFaq,
        ),
        SizedBox(height: 4.5.w),
        Text('Frequently asked questions', style: context.h2),
        SizedBox(height: 3.w),
        if (faqs.isEmpty)
          const EmptyState(
            icon: Icons.help_outline_rounded,
            title: 'No answers found',
            message: 'Try different words.',
          )
        else
          for (final f in faqs)
            SurfaceCard(
              margin: EdgeInsetsDirectional.only(bottom: 3.w),
              padding: EdgeInsets.zero,
              child: Theme(
                data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                child: ExpansionTile(
                  tilePadding: EdgeInsetsDirectional.symmetric(horizontal: 4.6.w),
                  childrenPadding: EdgeInsetsDirectional.fromSTEB(4.6.w, 0, 4.6.w, 4.1.w),
                  expandedCrossAxisAlignment: CrossAxisAlignment.start,
                  title: Text(f.question, style: context.title),
                  children: [Text(f.answer, style: context.body)],
                ),
              ),
            ),
      ],
    );
  }
}
