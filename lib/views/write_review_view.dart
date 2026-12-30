import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:rahhal/controllers/auth_controller.dart';
import 'package:rahhal/controllers/page_forms.dart';
import 'package:rahhal/controllers/review_controller.dart';
import 'package:rahhal/core/theme/app_theme.dart';
import 'package:rahhal/core/utils/validators.dart';
import 'package:rahhal/models/destination.dart';
import 'package:rahhal/widgets/app_page_scaffold.dart';
import 'package:rahhal/widgets/app_snack.dart';
import 'package:rahhal/widgets/labeled_field.dart';
import 'package:rahhal/widgets/primary_action_button.dart';
import 'package:rahhal/widgets/rating_stars.dart';
import 'package:rahhal/core/routes/app_routes.dart';

class WriteReviewView extends StatelessWidget {
  const WriteReviewView({super.key, required this.destination});

  final Destination destination;

  void _submit(BuildContext context, ReviewFormController form) {
    if (!form.formKey.currentState!.validate()) return;
    final author = context.read<AuthController>().profile.name;
    context.read<ReviewController>().add(
          destinationId: destination.id,
          author: author,
          rating: form.rating,
          text: form.text.text.trim(),
        );
    AppSnack.show(context, 'Thanks for your review!', icon: Icons.check_circle_rounded);
    Get.back(id: AppRoutes.navId);
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ReviewFormController(),
      child: Consumer<ReviewFormController>(
        builder: (context, form, _) => _content(context, form),
      ),
    );
  }

  Widget _content(BuildContext context, ReviewFormController form) {
    return AppPageScaffold(
      title: 'Write a review',
      children: [
        Text(destination.name, style: context.h1),
        SizedBox(height: 5.2.w),
        Text('Your rating', style: context.caption),
        SizedBox(height: 2.1.w),
        RatingStars(
          value: form.rating,
          size: 10.3.w,
          onChanged: form.setRating,
        ),
        SizedBox(height: 5.6.w),
        Form(
          key: form.formKey,
          child: LabeledField(
            label: 'Your experience',
            controller: form.text,
            maxLines: 5,
            hint: 'What did you love? Any tips for other travelers?',
            validator: (v) => Validators.required(v, 'A short review'),
          ),
        ),
        PrimaryActionButton(
          label: 'Submit review',
          icon: Icons.send_rounded,
          onPressed: () => _submit(context, form),
        ),
      ],
    );
  }
}
