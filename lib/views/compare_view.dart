import 'package:rahhal/models/destination.dart';
import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rahhal/controllers/compare_controller.dart';
import 'package:rahhal/controllers/home_controller.dart';
import 'package:rahhal/core/theme/app_colors.dart';
import 'package:rahhal/core/theme/app_theme.dart';
import 'package:rahhal/core/utils/formatters.dart';
import 'package:rahhal/widgets/app_page_scaffold.dart';
import 'package:rahhal/widgets/destination_chip_row.dart';
import 'package:rahhal/widgets/empty_state.dart';
import 'package:rahhal/widgets/surface_card.dart';

class CompareView extends StatelessWidget {
  const CompareView({super.key});

  @override
  Widget build(BuildContext context) {
    final all = context.watch<HomeController>().all;
    final c = context.watch<CompareController>();
    final a = c.a;
    final b = c.b;

    return AppPageScaffold(
      title: 'Compare',
      children: [
        if (a == null || b == null)
          const EmptyState(
            icon: Icons.compare_arrows_rounded,
            title: 'Nothing to compare',
            message: 'Open the Home tab first so destinations can load.',
          )
        else ...[
          Text('First place', style: context.caption),
          SizedBox(height: 2.1.w),
          DestinationChipRow(
              options: all, selectedId: a.id, onSelected: c.setA),
          SizedBox(height: 3.7.w),
          Text('Second place', style: context.caption),
          SizedBox(height: 2.1.w),
          DestinationChipRow(
              options: all, selectedId: b.id, onSelected: c.setB),
          SizedBox(height: 5.2.w),
          SurfaceCard(
            padding: EdgeInsets.symmetric(horizontal: 4.6.w, vertical: 2.1.w),
            child: Column(
              children: [
                _Row(label: '', left: a.name, right: b.name, header: true),
                _Row(
                    label: 'Rating',
                    left: '${a.rating}',
                    right: '${b.rating}',
                    leftWins: a.rating > b.rating,
                    rightWins: b.rating > a.rating),
                _Row(
                    label: 'Reviews',
                    left: '${a.reviews}',
                    right: '${b.reviews}',
                    leftWins: a.reviews > b.reviews,
                    rightWins: b.reviews > a.reviews),
                _Row(
                    label: 'Per day',
                    left: Formatters.jd(a.pricePerDay),
                    right: Formatters.jd(b.pricePerDay),
                    leftWins: a.pricePerDay < b.pricePerDay,
                    rightWins: b.pricePerDay < a.pricePerDay),
                _Row(
                    label: 'Suggested',
                    left: '${a.suggestedDays} days',
                    right: '${b.suggestedDays} days'),
                _Row(
                    label: 'Category',
                    left: a.category.label,
                    right: b.category.label),
                _Row(label: 'Region', left: a.region, right: b.region),
                _Row(
                    label: 'Best season',
                    left: a.bestSeason,
                    right: b.bestSeason,
                    last: true),
              ],
            ),
          ),
          SizedBox(height: 3.7.w),
          Text(
            'A green tick marks the better value: higher rating or reviews, lower price.',
            style: context.caption,
          ),
        ],
      ],
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({
    required this.label,
    required this.left,
    required this.right,
    this.leftWins = false,
    this.rightWins = false,
    this.header = false,
    this.last = false,
  });

  final String label;
  final String left;
  final String right;
  final bool leftWins;
  final bool rightWins;
  final bool header;
  final bool last;

  Widget _cell(BuildContext context, String text, bool wins, TextAlign align) {
    return Expanded(
      child: Row(
        mainAxisAlignment: align == TextAlign.left
            ? MainAxisAlignment.start
            : MainAxisAlignment.end,
        children: [
          if (wins && align == TextAlign.right)
            Icon(Icons.check_circle_rounded,
                size: 11.5.sp, color: AppColors.teal),
          if (wins && align == TextAlign.right) SizedBox(width: 1.w),
          Flexible(
            child: Text(
              text,
              textAlign: align,
              style: header ? context.h2 : context.title,
            ),
          ),
          if (wins && align == TextAlign.left) SizedBox(width: 1.w),
          if (wins && align == TextAlign.left)
            Icon(Icons.check_circle_rounded,
                size: 11.5.sp, color: AppColors.teal),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(vertical: 3.7.w),
          child: Row(
            children: [
              _cell(context, left, leftWins, TextAlign.left),
              SizedBox(
                width: 20.5.w,
                child: Text(label,
                    textAlign: TextAlign.center, style: context.caption),
              ),
              _cell(context, right, rightWins, TextAlign.right),
            ],
          ),
        ),
        if (!last) Divider(height: 0.3.w, color: context.hairline),
      ],
    );
  }
}
