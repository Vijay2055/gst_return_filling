import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:gst_filing/core/constants/app_constants.dart';
import 'package:gst_filing/core/theme/app_spacing.dart';
import 'package:gst_filing/features/auth/presentation/widgets/remember_me_tile_widget.dart';
import 'package:gst_filing/core/widgets/app_button.dart';
import 'package:gst_filing/core/widgets/app_text_field.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();

  @override
  void dispose() {
    // TODO: implement dispose
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          //----------------------------------------------------------
          // Email
          //----------------------------------------------------------
          AppTextField(
            label: 'Email Address',
            hint: 'Enter your email',
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            prefixIcon: Icons.email_outlined,
            controller: _emailCtrl,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return "Email is required";
              }

              if (!EmailValidator.validate(value)) {
                return "Please enter a valid email adreess";
              }
              return null;
            },
          ),

          const SizedBox(height: AppSpacing.lg),

          //----------------------------------------------------------
          // Password
          //----------------------------------------------------------
          AppTextField(
            label: 'Password',
            hint: 'Enter your password',
            obscureText: true,
            textInputAction: TextInputAction.done,
            controller: _passwordCtrl,
            prefixIcon: Icons.lock_outline,
            suffixIcon: Icons.visibility_off_outlined,

            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Password is required';
              }

              if (value.length < 8) {
                return 'Password must be at least 8 characters';
              }

              final passwordRegExp = RegExp(
                r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&^#()_\-+=]).{8,}$',
              );

              if (!passwordRegExp.hasMatch(value)) {
                return 'Password must contain uppercase,\n lowercase number and special character';
              }

              return null;
            },
          ),

          const SizedBox(height: AppSpacing.md),

          //----------------------------------------------------------
          // Remember Me + Forgot Password
          //----------------------------------------------------------
          const RememberMeTile(),

          const SizedBox(height: AppSpacing.xxxl),

          //----------------------------------------------------------
          // Login Button
          //----------------------------------------------------------
          AppButton(
            text: 'Login',
            onPressed: () {
              if (!_formKey.currentState!.validate()) {
                return;
              }
              context.go(AppConstants.dashboard);
            },
          ),
        ],
      ),
    );
  }
}
