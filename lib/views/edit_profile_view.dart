import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:rahhal/controllers/auth_controller.dart';
import 'package:rahhal/controllers/page_forms.dart';
import 'package:rahhal/core/theme/app_colors.dart';
import 'package:rahhal/core/theme/app_theme.dart';
import 'package:rahhal/core/utils/validators.dart';
import 'package:rahhal/widgets/app_page_scaffold.dart';
import 'package:rahhal/widgets/app_snack.dart';
import 'package:rahhal/widgets/labeled_field.dart';
import 'package:rahhal/widgets/primary_action_button.dart';
import 'package:rahhal/widgets/profile_avatar.dart';
import 'package:rahhal/core/routes/app_routes.dart';

class EditProfileView extends StatelessWidget {
  const EditProfileView({super.key});

  void _save(BuildContext context, ProfileFormController form) {
    if (!form.formKey.currentState!.validate()) return;
    context.read<AuthController>().updateProfile(
          name: form.name.text.trim(),
          country: form.country.text.trim(),
          avatarIndex: form.avatar,
        );
    AppSnack.show(context, 'Profile updated', icon: Icons.check_circle_rounded);
    Get.back(id: AppRoutes.navId);
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ProfileFormController(context.read<AuthController>().profile),
      child: Consumer<ProfileFormController>(
        builder: (context, form, _) => _content(context, form),
      ),
    );
  }

  Widget _content(BuildContext context, ProfileFormController form) {
    final email = context.read<AuthController>().profile.email;
    final preview = context.read<AuthController>().profile.copyWith(
          name: form.name.text,
          avatarIndex: form.avatar,
        );
    return AppPageScaffold(
      title: 'Edit profile',
      children: [
        Center(child: ProfileAvatar(profile: preview, size: 24.6.w)),
        SizedBox(height: 4.5.w),
        Text('Choose a colour', style: context.caption),
        SizedBox(height: 2.6.w),
        Wrap(
          spacing: 3.1.w,
          children: [
            for (var i = 0; i < ProfileAvatar.palettes.length; i++)
              GestureDetector(
                onTap: () => form.setAvatar(i),
                child: Container(
                  width: 10.3.w,
                  height: 10.3.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(colors: ProfileAvatar.palettes[i]),
                    border: Border.all(
                      color: form.avatar == i ? AppColors.terracotta : Colors.transparent,
                      width: 0.77.w,
                    ),
                  ),
                ),
              ),
          ],
        ),
        SizedBox(height: 6.1.w),
        if (email.isNotEmpty) ...[
          Text('Email', style: context.caption),
          SizedBox(height: 1.5.w),
          Text(email, style: context.title),
          SizedBox(height: 5.2.w),
        ],
        Form(
          key: form.formKey,
          child: Column(
            children: [
              LabeledField(
                label: 'Name',
                controller: form.name,
                icon: Icons.person_outline_rounded,
                validator: (v) => Validators.required(v, 'Name'),
              ),
              LabeledField(
                label: 'Country',
                controller: form.country,
                icon: Icons.public_rounded,
                hint: 'Where are you from?',
              ),
            ],
          ),
        ),
        PrimaryActionButton(label: 'Save changes', icon: Icons.check_rounded, onPressed: () => _save(context, form)),
      ],
    );
  }
}
