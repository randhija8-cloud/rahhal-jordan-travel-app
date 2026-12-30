import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:rahhal/models/destination.dart';
import 'package:rahhal/widgets/sort_chip.dart';

/// Horizontal list of chips used to pick one destination.
class DestinationChipRow extends StatelessWidget {
  const DestinationChipRow({
    super.key,
    required this.options,
    required this.selectedId,
    required this.onSelected,
  });

  final List<Destination> options;
  final String? selectedId;
  final ValueChanged<Destination> onSelected;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 10.8.w,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: options.length,
        separatorBuilder: (_, __) => SizedBox(width: 2.1.w),
        itemBuilder: (context, i) {
          final d = options[i];
          return SortChip(
            label: d.name,
            selected: d.id == selectedId,
            onTap: () => onSelected(d),
          );
        },
      ),
    );
  }
}
