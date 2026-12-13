import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:rahhal/controllers/trip_controller.dart';
import 'package:rahhal/core/theme/app_colors.dart';
import 'package:rahhal/core/theme/app_theme.dart';
import 'package:rahhal/core/utils/formatters.dart';
import 'package:rahhal/models/trip_plan.dart';
import 'package:rahhal/widgets/number_stepper.dart';
import 'package:rahhal/widgets/primary_action_button.dart';
import 'package:rahhal/widgets/trip_summary_card.dart';

/// Optional, editable trip details: name, start date, travel style, group
/// size. Every field can be left alone; the trip works without any of them.
class TripEditSheet extends StatefulWidget {
  const TripEditSheet({super.key});

  static Future<void> show(BuildContext context) {
    return Get.bottomSheet<void>(
      const TripEditSheet(),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
    );
  }

  @override
  State<TripEditSheet> createState() => _TripEditSheetState();
}

class _TripEditSheetState extends State<TripEditSheet> {
  late final TripController _trip = context.read<TripController>();
  late final TextEditingController _name = TextEditingController(text: _trip.name);
  late DateTime? _start = _trip.startDate;
  late TravelStyle _style = _trip.style;
  late int _travelers = _trip.travelers;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _start ?? now,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 3),
    );
    if (picked != null) setState(() => _start = picked);
  }

  Widget _label(String text) => Padding(
        padding: EdgeInsets.only(top: 4.5.w, bottom: 2.1.w),
        child: Text(text, style: context.caption),
      );

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.of(context).viewInsets.bottom;
    return Padding(
      padding: EdgeInsets.only(bottom: bottom),
      child: Container(
        margin: EdgeInsets.all(3.1.w),
        padding: EdgeInsets.fromLTRB(6.2.w, 3.7.w, 6.2.w, 6.1.w),
        decoration: BoxDecoration(
          color: context.cardSurface,
          borderRadius: BorderRadius.circular(AppRadius.xl),
        ),
        child: SafeArea(
          top: false,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 11.3.w,
                    height: 1.3.w,
                    decoration: BoxDecoration(
                      color: context.hairline,
                      borderRadius: BorderRadius.circular(0.77.w),
                    ),
                  ),
                ),
                SizedBox(height: 4.1.w),
                Text('Trip details', style: context.h2),
                Text(
                  'All optional. You can change them any time.',
                  style: context.caption,
                ),
                _label('Trip name'),
                TextField(
                  controller: _name,
                  decoration: InputDecoration(
                    hintText: 'My Jordan Trip',
                    filled: true,
                    fillColor: context.isDark ? AppColors.night : AppColors.sand,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(4.1.w),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                _label('Start date'),
                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: _pickDate,
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 4.1.w, vertical: 3.9.w),
                          decoration: BoxDecoration(
                            color: context.isDark ? AppColors.night : AppColors.sand,
                            borderRadius: BorderRadius.circular(4.1.w),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.event_rounded, size: 15.4.sp, color: AppColors.terracotta),
                              SizedBox(width: 2.6.w),
                              Text(
                                _start == null
                                    ? 'Choose a date'
                                    : Formatters.full(_start!),
                                style: context.title,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    if (_start != null)
                      IconButton(
                        tooltip: 'Clear',
                        onPressed: () => setState(() => _start = null),
                        icon: const Icon(Icons.close_rounded),
                      ),
                  ],
                ),
                _label('Travel style'),
                Row(
                  children: [
                    for (final s in TravelStyle.values)
                      Expanded(
                        child: Padding(
                          padding: EdgeInsetsDirectional.only(end: 2.1.w),
                          child: GestureDetector(
                            onTap: () => setState(() => _style = s),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 220),
                              padding: EdgeInsets.symmetric(vertical: 3.7.w),
                              decoration: BoxDecoration(
                                color: _style == s
                                    ? AppColors.terracotta
                                    : (context.isDark ? AppColors.night : AppColors.sand),
                                borderRadius: BorderRadius.circular(4.1.w),
                              ),
                              child: Column(
                                children: [
                                  Icon(s.icon,
                                      color: _style == s ? Colors.white : context.textMuted),
                                  SizedBox(height: 1.5.w),
                                  Text(
                                    s.label,
                                    style: TextStyle(
                                      fontWeight: FontWeight.w800,
                                      fontSize: 10.sp,
                                      color: _style == s ? Colors.white : context.textPrimary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                _label('Travelers'),
                NumberStepper(
                  value: _travelers,
                  onChanged: (v) => setState(() => _travelers = v),
                ),
                SizedBox(height: 6.1.w),
                PrimaryActionButton(
                  label: 'Save trip details',
                  icon: Icons.check_rounded,
                  height: 13.4.w,
                  onPressed: () {
                    _trip.updatePlan(
                      name: _name.text,
                      startDate: _start,
                      clearStartDate: _start == null,
                      style: _style,
                      travelers: _travelers,
                    );
                    Get.back();
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Keeps the helper extension reachable for callers that only import this file.
String tripDisplayName(BuildContext context, TripController trip) =>
    context.tripTitle(trip);
