import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:rahhal/core/theme/app_colors.dart';
import 'package:rahhal/core/theme/app_theme.dart';
import 'package:rahhal/models/phrase.dart';
import 'package:rahhal/widgets/surface_card.dart';

class PhraseCard extends StatelessWidget {
  const PhraseCard({
    super.key,
    required this.phrase,
    required this.saved,
    required this.onToggleSaved,
  });

  final Phrase phrase;
  final bool saved;
  final VoidCallback onToggleSaved;

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      margin: EdgeInsetsDirectional.only(bottom: 2.6.w),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(phrase.english, style: context.title),
                SizedBox(height: 1.w),
                Text(phrase.transliteration, style: context.caption),
              ],
            ),
          ),
          Text(
            phrase.arabic,
            textDirection: TextDirection.rtl,
            style: TextStyle(
              fontSize: 16.9.sp,
              fontWeight: FontWeight.w800,
              color: AppColors.terracotta,
            ),
          ),
          SizedBox(width: 1.5.w),
          IconButton(
            tooltip: saved ? 'Remove from saved' : 'Save phrase',
            onPressed: onToggleSaved,
            icon: Icon(
              saved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
              color: saved ? AppColors.gold : context.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}
