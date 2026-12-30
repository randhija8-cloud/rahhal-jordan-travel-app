import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:rahhal/controllers/booking_controller.dart';
import 'package:rahhal/core/routes/app_routes.dart';
import 'package:rahhal/core/utils/formatters.dart';
import 'package:rahhal/models/experience.dart';
import 'package:rahhal/widgets/app_page_scaffold.dart';
import 'package:rahhal/widgets/app_snack.dart';
import 'package:rahhal/widgets/booking_card.dart';
import 'package:rahhal/widgets/confirmation_sheet.dart';
import 'package:rahhal/widgets/empty_state.dart';

class BookingsView extends StatelessWidget {
  const BookingsView({super.key});

  Future<void> _cancel(BuildContext context, BookingController c, Booking b) async {
    final ok = await ConfirmationSheet.show(
      context,
      title: 'Cancel this booking?',
      message: '${b.experience.title} on ${Formatters.full(b.date)} will be cancelled.',
      confirmLabel: 'Cancel booking',
      icon: Icons.event_busy_rounded,
      destructive: true,
    );
    if (!ok || !context.mounted) return;
    c.cancel(b.id);
    AppSnack.show(context, 'Booking cancelled', icon: Icons.event_busy_rounded);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.watch<BookingController>();
    final items = c.bookings;
    return AppPageScaffold(
      title: 'My bookings',
      children: [
        if (items.isEmpty)
          EmptyState(
            icon: Icons.confirmation_number_outlined,
            title: 'No bookings yet',
            message: 'Find a tour or activity and book it in a few taps.',
            actionLabel: 'Browse experiences',
            onAction: () => Get.toNamed(AppRoutes.experiences, id: AppRoutes.navId),
          )
        else
          for (final b in items)
            BookingCard(booking: b, onCancel: () => _cancel(context, c, b)),
      ],
    );
  }
}
