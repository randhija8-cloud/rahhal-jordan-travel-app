import 'package:sizer/sizer.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rahhal/controllers/auth_controller.dart';
import 'package:rahhal/controllers/page_forms.dart';
import 'package:rahhal/core/routes/app_routes.dart';
import 'package:rahhal/core/utils/validators.dart';
import 'package:rahhal/widgets/app_snack.dart';
import 'package:rahhal/widgets/auth_scaffold.dart';
import 'package:rahhal/widgets/labeled_field.dart';
import 'package:rahhal/widgets/primary_action_button.dart';
import 'package:rahhal/core/theme/app_theme.dart';

/// Login. It is the entry point for users who are not signed in.
class SignInView extends StatelessWidget {
  const SignInView({super.key});

  Future<void> _submit(BuildContext context, AuthFormController form) async {
    if (!form.formKey.currentState!.validate()) return;
    final auth = context.read<AuthController>();
    await auth.signIn(form.email.text.trim(), form.password.text);
    if (!context.mounted) return;
    AppSnack.show(
      context,
      'Welcome back, ${auth.profile.name}!',
      icon: Icons.waving_hand_rounded,
    );
    Get.offAllNamed(AppRoutes.main);
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AuthFormController(),
      child: Consumer<AuthFormController>(
        builder: (context, form, _) => _content(context, form),
      ),
    );
  }

  Widget _content(BuildContext context, AuthFormController form) {
    final busy = context.watch<AuthController>().busy;
    return AuthScaffold(
      title: 'Welcome back',
      subtitle: 'Sign in to keep your trips and badges together.',
      children: [
        Form(
          key: form.formKey,
          child: Column(
            children: [
              LabeledField(
                label: 'Email',
                controller: form.email,
                icon: Icons.mail_outline_rounded,
                keyboardType: TextInputType.emailAddress,
                validator: Validators.email,
              ),
              LabeledField(
                label: 'Password',
                controller: form.password,
                icon: Icons.lock_outline_rounded,
                obscure: true,
                validator: Validators.password,
              ),
            ],
          ),
        ),
        PrimaryActionButton(label: 'Sign in', loading: busy, onPressed: () => _submit(context, form)),
        SizedBox(height: 4.1.w),
        Center(
          child: TextButton(
            onPressed: () => Get.offNamed(AppRoutes.signUp),
            child: const Text('New here? Create an account'),
          ),
        ),
        SizedBox(height: 2.1.w),
        Text(
          'Demo only: any valid email works and nothing is sent anywhere.',
          style: context.caption,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
