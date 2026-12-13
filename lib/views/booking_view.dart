import 'package:sizer/sizer.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rahhal/controllers/booking_controller.dart';
import 'package:rahhal/core/routes/app_routes.dart';
import 'package:rahhal/core/theme/app_colors.dart';
import 'package:rahhal/core/theme/app_theme.dart';
import 'package:rahhal/core/utils/formatters.dart';
import 'package:rahhal/models/experience.dart';
import 'package:rahhal/widgets/destination_image.dart';
import 'package:rahhal/widgets/app_page_scaffold.dart';
import 'package:rahhal/widgets/number_stepper.dart';
import 'package:rahhal/widgets/primary_action_button.dart';
import 'package:rahhal/widgets/surface_card.dart';

class BookingView extends StatefulWidget {
  const BookingView({super.key, required this.args});

  final BookingArgs args;

  @override
  State<BookingView> createState() => _BookingViewState();
}

class _BookingViewState extends State<BookingView> {
  late DateTime _date;
  int _guests = 2;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _date = DateTime(now.year, now.month, now.day + 3);
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: now,
      lastDate: DateTime(now.year + 1, now.month, now.day),
    );
    if (picked != null) setState(() => _date = picked);
  }

  void _confirm() {
    final booking = context.read<BookingController>().book(
          experience: widget.args.experience,
          destination: widget.args.destination,
          date: _date,
          guests: _guests,
        );
    Get.offNamed(
      AppRoutes.bookingDone,
      arguments: booking,
    );
  }

  @override
  Widget build(BuildContext context) {
    final e = widget.args.experience;
    final total = e.priceJd * _guests;
    return AppPageScaffold(
      title: 'Book experience',
      bottom: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(6.2.w, 2.1.w, 6.2.w, 4.1.w),
        child: PrimaryActionButton(
          label: 'Confirm booking · ${Formatters.jd(total)}',
          icon: Icons.check_rounded,
          onPressed: _confirm,
        ),
      ),
      children: [
        SizedBox(
          height: 38.5.w,
          child: DestinationImage(
            destination: widget.args.destination,
            borderRadius: BorderRadius.circular(AppRadius.lg),
          ),
        ),
        SizedBox(height: 4.5.w),
        Text(e.title, style: context.h1),
        SizedBox(height: 1.5.w),
        Text(
          '${widget.args.destination.name} · ${e.duration}',
          style: context.body,
        ),
        SizedBox(height: 5.6.w),
        SurfaceCard(
          onTap: _pickDate,
          child: Row(
            children: [
              const Icon(Icons.calendar_month_rounded, color: AppColors.terracotta),
              SizedBox(width: 3.6.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Date', style: context.caption),
                    Text(Formatters.full(_date), style: context.title),
                  ],
                ),
              ),
              Icon(Icons.edit_calendar_rounded, color: context.textMuted),
            ],
          ),
        ),
        SizedBox(height: 3.w),
        SurfaceCard(
          child: Row(
            children: [
              const Icon(Icons.group_rounded, color: AppColors.teal),
              SizedBox(width: 3.6.w),
              Expanded(child: Text('Guests', style: context.title)),
              NumberStepper(
                value: _guests,
                max: 10,
                onChanged: (v) => setState(() => _guests = v),
              ),
            ],
          ),
        ),
        SizedBox(height: 3.w),
        SurfaceCard(
          child: Column(
            children: [
              Row(
                children: [
                  Text('${Formatters.jd(e.priceJd)} × $_guests', style: context.body),
                  const Spacer(),
                  Text(Formatters.jd(total), style: context.title),
                ],
              ),
            ],
          ),
        ),
        SizedBox(height: 3.7.w),
        Text(
          'This is a demo flow. No payment is taken and nothing is actually reserved.',
          style: context.caption,
        ),
      ],
    );
  }
}
