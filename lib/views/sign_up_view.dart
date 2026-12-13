import 'package:sizer/sizer.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rahhal/controllers/auth_controller.dart';
import 'package:rahhal/core/routes/app_routes.dart';
import 'package:rahhal/core/utils/validators.dart';
import 'package:rahhal/widgets/app_snack.dart';
import 'package:rahhal/widgets/auth_scaffold.dart';
import 'package:rahhal/widgets/labeled_field.dart';
import 'package:rahhal/widgets/primary_action_button.dart';

/// Create account. Shown at the start of the app, next to Login.
class SignUpView extends StatefulWidget {
  const SignUpView({super.key});

  @override
  State<SignUpView> createState() => _SignUpViewState();
}

class _SignUpViewState extends State<SignUpView> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final auth = context.read<AuthController>();
    await auth.signUp(_name.text.trim(), _email.text.trim(), _password.text);
    if (!mounted) return;
    AppSnack.show(
      context,
      'Account created. Welcome, ${auth.profile.name}!',
      icon: Icons.celebration_rounded,
    );
    Get.offAllNamed(AppRoutes.main);
  }

  @override
  Widget build(BuildContext context) {
    final busy = context.watch<AuthController>().busy;
    return AuthScaffold(
      title: 'Join Rahhal',
      subtitle: 'It takes less than a minute.',
      destinationId: 'wadi-rum',
      children: [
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
                label: 'Email',
                controller: _email,
                icon: Icons.mail_outline_rounded,
                keyboardType: TextInputType.emailAddress,
                validator: Validators.email,
              ),
              LabeledField(
                label: 'Password',
                controller: _password,
                icon: Icons.lock_outline_rounded,
                obscure: true,
                validator: Validators.password,
              ),
            ],
          ),
        ),
        PrimaryActionButton(
            label: 'Create account', loading: busy, onPressed: _submit),
        SizedBox(height: 4.1.w),
        Center(
          child: TextButton(
            onPressed: () => Get.offNamed(AppRoutes.signIn),
            child: const Text('Already have an account? Sign in'),
          ),
        ),
      ],
    );
  }
}
