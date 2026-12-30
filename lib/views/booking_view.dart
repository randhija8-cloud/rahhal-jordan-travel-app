import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:rahhal/controllers/booking_controller.dart';
import 'package:rahhal/controllers/page_forms.dart';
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

class BookingView extends StatelessWidget {
  const BookingView({super.key, required this.args});

  final BookingArgs args;

  Future<void> _pickDate(BuildContext context, BookingDraftController draft) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: draft.date,
      firstDate: now,
      lastDate: DateTime(now.year + 1, now.month, now.day),
    );
    if (picked != null) draft.setDate(picked);
  }

  void _confirm(BuildContext context, BookingDraftController draft) {
    final booking = context.read<BookingController>().book(
          experience: args.experience,
          destination: args.destination,
          date: draft.date,
          guests: draft.guests,
        );
    Get.offNamed(
      AppRoutes.bookingDone,
      arguments: booking,
      id: AppRoutes.navId,
    );
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => BookingDraftController(),
      child: Consumer<BookingDraftController>(
        builder: (context, draft, _) => _content(context, draft),
      ),
    );
  }

  Widget _content(BuildContext context, BookingDraftController draft) {
    final e = args.experience;
    final total = e.priceJd * draft.guests;
    return AppPageScaffold(
      title: 'Book experience',
      bottom: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(6.2.w, 2.1.w, 6.2.w, 4.1.w),
        child: PrimaryActionButton(
          label: 'Confirm booking · ${Formatters.jd(total)}',
          icon: Icons.check_rounded,
          onPressed: () => _confirm(context, draft),
        ),
      ),
      children: [
        SizedBox(
          height: 38.5.w,
          child: DestinationImage(
            destination: args.destination,
            borderRadius: BorderRadius.circular(AppRadius.lg),
          ),
        ),
        SizedBox(height: 4.5.w),
        Text(e.title, style: context.h1),
        SizedBox(height: 1.5.w),
        Text(
          '${args.destination.name} · ${e.duration}',
          style: context.body,
        ),
        SizedBox(height: 5.6.w),
        SurfaceCard(
          onTap: () => _pickDate(context, draft),
          child: Row(
            children: [
              const Icon(Icons.calendar_month_rounded, color: AppColors.terracotta),
              SizedBox(width: 3.6.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Date', style: context.caption),
                    Text(Formatters.full(draft.date), style: context.title),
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
                value: draft.guests,
                max: 10,
                onChanged: draft.setGuests,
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
                  Text('${Formatters.jd(e.priceJd)} × ${draft.guests}', style: context.body),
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
