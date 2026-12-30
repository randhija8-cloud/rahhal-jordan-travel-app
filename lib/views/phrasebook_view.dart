import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rahhal/controllers/phrasebook_controller.dart';
import 'package:rahhal/models/phrase.dart';
import 'package:rahhal/widgets/app_page_scaffold.dart';
import 'package:rahhal/widgets/app_search_field.dart';
import 'package:rahhal/widgets/empty_state.dart';
import 'package:rahhal/widgets/phrase_card.dart';
import 'package:rahhal/widgets/sort_chip.dart';

class PhrasebookView extends StatelessWidget {
  const PhrasebookView({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.watch<PhrasebookController>();
    final items = c.items;
    return AppPageScaffold(
      title: 'Phrasebook',
      children: [
        AppSearchField(
          hint: 'Search phrases',
          onChanged: context.read<PhrasebookController>().setQuery,
        ),
        SizedBox(height: 3.7.w),
        SizedBox(
          height: 10.8.w,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              SortChip(
                label: 'All',
                selected: c.category == null && !c.savedOnly,
                onTap: () {
                  c.selectCategory(null);
                  if (c.savedOnly) c.toggleSavedOnly();
                },
              ),
              SizedBox(width: 2.1.w),
              SortChip(
                label: 'Saved',
                selected: c.savedOnly,
                onTap: c.toggleSavedOnly,
              ),
              for (final cat in PhraseCategory.values) ...[
                SizedBox(width: 2.1.w),
                SortChip(
                  label: cat.label,
                  selected: c.category == cat,
                  onTap: () => c.selectCategory(cat),
                ),
              ],
            ],
          ),
        ),
        SizedBox(height: 4.5.w),
        if (items.isEmpty)
          const EmptyState(
            icon: Icons.translate_rounded,
            title: 'No phrases found',
            message: 'Try another word or category.',
          )
        else
          for (final p in items)
            PhraseCard(
              phrase: p,
              saved: c.isSaved(p.id),
              onToggleSaved: () => c.toggleSaved(p.id),
            ),
      ],
    );
  }
}
