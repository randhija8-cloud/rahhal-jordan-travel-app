import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:rahhal/controllers/packing_controller.dart';
import 'package:rahhal/controllers/trip_controller.dart';
import 'package:rahhal/widgets/app_snack.dart';
import 'package:rahhal/widgets/primary_action_button.dart';
import 'package:rahhal/core/theme/app_colors.dart';
import 'package:rahhal/core/theme/app_theme.dart';
import 'package:rahhal/widgets/app_page_scaffold.dart';
import 'package:rahhal/widgets/progress_line.dart';
import 'package:rahhal/widgets/surface_card.dart';

class PackingView extends StatelessWidget {
  const PackingView({super.key});

  Future<void> _addItem(BuildContext context, String group) async {
    final controller = TextEditingController();
    final label = await Get.dialog<String>(
      AlertDialog(
        title: Text('Add to $group'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(hintText: 'Item name'),
          onSubmitted: (v) => Get.back(result: v),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Get.back(result: controller.text),
            child: const Text('Add'),
          ),
        ],
      ),
    );
    controller.dispose();
    if (label != null && context.mounted) {
      context.read<PackingController>().add(group, label);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.watch<PackingController>();
    final trip = context.watch<TripController>();
    final tripDestinations = trip.stops.map((s) => s.destination).toList();
    final pending = [
      for (final label in PackingController.suggestionsFor(tripDestinations))
        if (!c.items.any((i) => i.label == label)) label,
    ];
    return AppPageScaffold(
      title: 'Packing list',
      trailing: IconButton(
        tooltip: 'Uncheck all',
        onPressed: c.reset,
        icon: const Icon(Icons.restart_alt_rounded),
      ),
      children: [
        SurfaceCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text('${c.done} of ${c.total} packed', style: context.title),
                  const Spacer(),
                  Text('${(c.progress * 100).round()}%', style: context.title),
                ],
              ),
              SizedBox(height: 3.w),
              ProgressLine(value: c.progress, color: AppColors.teal),
            ],
          ),
        ),
        if (trip.stops.isNotEmpty) ...[
          SizedBox(height: 3.7.w),
          PrimaryActionButton(
            label: 'Add suggestions for my trip',
            icon: Icons.auto_awesome_rounded,
            outlined: true,
            height: 12.8.w,
            onPressed: () {
              final added = c.addSuggestions(tripDestinations);
              AppSnack.show(
                context,
                added > 0
                    ? '$added items added for your trip'
                    : 'Your list already covers your trip',
                icon: Icons.check_circle_rounded,
              );
            },
          ),
          if (pending.isNotEmpty)
            Padding(
              padding: EdgeInsets.only(top: 2.1.w),
              child: Text(
                "${pending.length} ideas based on ${tripDestinations.map((d) => d.name).join(', ')}",
                style: context.caption,
              ),
            ),
        ],
        SizedBox(height: 5.2.w),
        for (final group in c.groups) ...[
          Row(
            children: [
              Expanded(child: Text(group, style: context.h2)),
              IconButton(
                tooltip: 'Add item',
                onPressed: () => _addItem(context, group),
                icon: const Icon(Icons.add_circle_outline_rounded),
              ),
            ],
          ),
          SurfaceCard(
            padding: EdgeInsets.symmetric(horizontal: 1.5.w, vertical: 1.w),
            margin: EdgeInsetsDirectional.only(bottom: 4.1.w),
            child: Column(
              children: [
                for (final item in c.inGroup(group))
                  Dismissible(
                    key: ValueKey(item.id),
                    direction: DismissDirection.endToStart,
                    background: Container(
                      alignment: AlignmentDirectional.centerEnd,
                      padding: EdgeInsetsDirectional.only(end: 4.6.w),
                      child: const Icon(Icons.delete_outline_rounded,
                          color: AppColors.heart),
                    ),
                    onDismissed: (_) => c.remove(item.id),
                    child: CheckboxListTile(
                      value: item.checked,
                      onChanged: (_) => c.toggle(item.id),
                      activeColor: AppColors.teal,
                      controlAffinity: ListTileControlAffinity.leading,
                      contentPadding:
                          EdgeInsetsDirectional.symmetric(horizontal: 2.1.w),
                      title: Text(
                        item.label,
                        style: context.title.copyWith(
                          decoration:
                              item.checked ? TextDecoration.lineThrough : null,
                          color: item.checked
                              ? context.textMuted
                              : context.textPrimary,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
        Text('Swipe an item to remove it.', style: context.caption),
      ],
    );
  }
}
