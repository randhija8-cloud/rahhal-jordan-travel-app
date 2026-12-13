import 'package:sizer/sizer.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rahhal/controllers/booking_controller.dart';
import 'package:rahhal/controllers/home_controller.dart';
import 'package:rahhal/core/routes/app_routes.dart';
import 'package:rahhal/core/theme/app_theme.dart';
import 'package:rahhal/models/destination.dart';
import 'package:rahhal/models/experience.dart';
import 'package:rahhal/widgets/app_page_scaffold.dart';
import 'package:rahhal/widgets/destination_chip_row.dart';
import 'package:rahhal/widgets/empty_state.dart';
import 'package:rahhal/widgets/experience_card.dart';
import 'package:rahhal/widgets/loading_skeleton.dart';

class ExperiencesView extends StatefulWidget {
  const ExperiencesView({super.key, this.initial});

  final Destination? initial;

  @override
  State<ExperiencesView> createState() => _ExperiencesViewState();
}

class _ExperiencesViewState extends State<ExperiencesView> {
  Destination? _selected;

  @override
  void initState() {
    super.initState();
    _selected = widget.initial;
  }

  @override
  Widget build(BuildContext context) {
    final home = context.watch<HomeController>();
    final all = home.all;
    final current = _selected ?? (all.isEmpty ? null : all.first);
    final experiences = current == null
        ? const <Experience>[]
        : context.watch<BookingController>().experiencesFor(current.id);

    return AppPageScaffold(
      title: 'Experiences',
      trailing: IconButton(
        tooltip: 'My bookings',
        onPressed: () => Get.toNamed(AppRoutes.bookings),
        icon: const Icon(Icons.confirmation_number_outlined),
      ),
      children: [
        if (current == null)
          home.state == LoadState.loading
              ? const LoadingSkeleton(padding: EdgeInsets.zero, count: 3)
              : EmptyState(
                  icon: Icons.local_activity_outlined,
                  title: 'Nothing to book yet',
                  message: 'Destinations could not be loaded. Try again.',
                  actionLabel: 'Try again',
                  onAction: home.load,
                )
        else ...[
          DestinationChipRow(
            options: all,
            selectedId: current.id,
            onSelected: (d) => setState(() => _selected = d),
          ),
          SizedBox(height: 4.5.w),
          Text(
            'Things to do in ${current.name}',
            style: context.h2,
          ),
          SizedBox(height: 3.7.w),
          for (final e in experiences)
            ExperienceCard(
              experience: e,
              onBook: () => Get.toNamed(
                AppRoutes.booking,
                arguments: BookingArgs(e, current),
              ),
            ),
        ],
      ],
    );
  }
}
