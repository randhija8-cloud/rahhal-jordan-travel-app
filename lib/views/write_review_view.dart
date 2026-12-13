import 'package:sizer/sizer.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rahhal/controllers/auth_controller.dart';
import 'package:rahhal/controllers/review_controller.dart';
import 'package:rahhal/core/theme/app_theme.dart';
import 'package:rahhal/core/utils/validators.dart';
import 'package:rahhal/models/destination.dart';
import 'package:rahhal/widgets/app_page_scaffold.dart';
import 'package:rahhal/widgets/app_snack.dart';
import 'package:rahhal/widgets/labeled_field.dart';
import 'package:rahhal/widgets/primary_action_button.dart';
import 'package:rahhal/widgets/rating_stars.dart';

class WriteReviewView extends StatefulWidget {
  const WriteReviewView({super.key, required this.destination});

  final Destination destination;

  @override
  State<WriteReviewView> createState() => _WriteReviewViewState();
}

class _WriteReviewViewState extends State<WriteReviewView> {
  final _formKey = GlobalKey<FormState>();
  final _text = TextEditingController();
  double _rating = 5;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    final author = context.read<AuthController>().profile.name;
    context.read<ReviewController>().add(
          destinationId: widget.destination.id,
          author: author,
          rating: _rating,
          text: _text.text.trim(),
        );
    AppSnack.show(context, 'Thanks for your review!', icon: Icons.check_circle_rounded);
    Get.back();
  }

  @override
  Widget build(BuildContext context) {
    return AppPageScaffold(
      title: 'Write a review',
      children: [
        Text(widget.destination.name, style: context.h1),
        SizedBox(height: 5.2.w),
        Text('Your rating', style: context.caption),
        SizedBox(height: 2.1.w),
        RatingStars(
          value: _rating,
          size: 10.3.w,
          onChanged: (v) => setState(() => _rating = v),
        ),
        SizedBox(height: 5.6.w),
        Form(
          key: _formKey,
          child: LabeledField(
            label: 'Your experience',
            controller: _text,
            maxLines: 5,
            hint: 'What did you love? Any tips for other travelers?',
            validator: (v) => Validators.required(v, 'A short review'),
          ),
        ),
        PrimaryActionButton(
          label: 'Submit review',
          icon: Icons.send_rounded,
          onPressed: _submit,
        ),
      ],
    );
  }
}
