import 'package:sizer/sizer.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rahhal/controllers/auth_controller.dart';
import 'package:rahhal/core/theme/app_colors.dart';
import 'package:rahhal/core/theme/app_theme.dart';
import 'package:rahhal/core/utils/validators.dart';
import 'package:rahhal/widgets/app_page_scaffold.dart';
import 'package:rahhal/widgets/app_snack.dart';
import 'package:rahhal/widgets/labeled_field.dart';
import 'package:rahhal/widgets/primary_action_button.dart';
import 'package:rahhal/widgets/profile_avatar.dart';

class EditProfileView extends StatefulWidget {
  const EditProfileView({super.key});

  @override
  State<EditProfileView> createState() => _EditProfileViewState();
}

class _EditProfileViewState extends State<EditProfileView> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _name;
  late final TextEditingController _country;
  late int _avatar;

  @override
  void initState() {
    super.initState();
    final p = context.read<AuthController>().profile;
    _name = TextEditingController(text: p.name);
    _country = TextEditingController(text: p.country);
    _avatar = p.avatarIndex;
  }

  @override
  void dispose() {
    _name.dispose();
    _country.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    context.read<AuthController>().updateProfile(
          name: _name.text.trim(),
          country: _country.text.trim(),
          avatarIndex: _avatar,
        );
    AppSnack.show(context, 'Profile updated', icon: Icons.check_circle_rounded);
    Get.back();
  }

  @override
  Widget build(BuildContext context) {
    final email = context.read<AuthController>().profile.email;
    final preview = context.read<AuthController>().profile.copyWith(
          name: _name.text,
          avatarIndex: _avatar,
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
                onTap: () => setState(() => _avatar = i),
                child: Container(
                  width: 10.3.w,
                  height: 10.3.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(colors: ProfileAvatar.palettes[i]),
                    border: Border.all(
                      color: _avatar == i ? AppColors.terracotta : Colors.transparent,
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
          key: _formKey,
          child: Column(
            children: [
              LabeledField(
                label: 'Name',
                controller: _name,
                icon: Icons.person_outline_rounded,
                validator: (v) => Validators.required(v, 'Name'),
              ),
              LabeledField(
                label: 'Country',
                controller: _country,
                icon: Icons.public_rounded,
                hint: 'Where are you from?',
              ),
            ],
          ),
        ),
        PrimaryActionButton(label: 'Save changes', icon: Icons.check_rounded, onPressed: _save),
      ],
    );
  }
}
