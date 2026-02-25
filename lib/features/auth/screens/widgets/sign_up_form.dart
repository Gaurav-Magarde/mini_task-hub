import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mini_taskhub/features/auth/screens/widgets/text_form_field_widget.dart';
import 'package:mini_taskhub/features/screen_redirect.dart';

import '../../../../app/app_theme.dart';
import '../../../../utils/snackbar_service.dart';
import '../../../../utils/validators.dart';
import '../../auth_controller.dart';
import '../../auth_state.dart';
import '../login_screen.dart';

class SignUpFormWidget extends ConsumerWidget {
  const SignUpFormWidget({
    super.key,
    required this.formKey,
    required this.emailController,
    required this.nameController,
    required this.passwordController,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController emailController;
  final TextEditingController nameController;
  final TextEditingController passwordController;

  @override
  Widget build(BuildContext context, ref) {
    final authController = ref.read(authControllerProvider.notifier);
    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextFormFieldWidget(
            validator: (text) {
              return TValidator.validateEmptyText('name', text);
            },
            prefixIcon: Icons.person,
            label: 'Enter your name ',
            controller: nameController,
          ),
          SizedBox(height: 16),

          TextFormFieldWidget(
            validator: (text) {
              return TValidator.validateEmail(text);
            },
            label: 'Enter email Address',
            prefixIcon: Icons.email_outlined,
            controller: emailController,
          ),
          SizedBox(height: 16),

          Consumer(
            builder: (_, ref, _) {
              final isObscure = ref.watch(
                authScreenStateProvider.select((S) => S.isPasswordObscure),
              );
              return TextFormFieldWidget(
                obscureText: isObscure,
                validator: (text) {
                  return TValidator.validatePassword(text);
                },
                label: 'Enter your password',
                prefixIcon: Icons.lock_outline,
                suffix: InkWell(
                  onTap: () {
                    ref
                        .read(authControllerProvider.notifier)
                        .togglePasswordObsecure();
                  },
                  child: Icon(
                    !isObscure ? Icons.remove_red_eye : Icons.visibility_off,
                    color: Colors.grey,
                  ),
                ),
                controller: passwordController,
              );
            },
          ),
          SizedBox(height: 8),

          Consumer(
            builder: (_, ref, _) {
              final isLogging = ref.watch(
                authScreenStateProvider.select((S) => S.isUserLogging),
              );
              return ElevatedButton(
                onPressed: () async {
                  if (formKey.currentState!.validate()) {
                    try {
                      await authController.signUpWithEmail(
                        email: emailController.text,
                        password: passwordController.text,
                        name: nameController.text,
                      );
                      if (!context.mounted) return;
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ScreenRedirect(),
                        ),
                      );
                    } catch (e) {
                      if (!context.mounted) return;
                      SnackBarService.showCustomSnackBar(context, e.toString());
                    }
                  }
                },
                child: isLogging
                    ? Center(
                        child: CircularProgressIndicator(color: Colors.white),
                      )
                    : Text('Sign up'),
              );
            },
          ),
          const SizedBox(height: 16),

          InkWell(
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return LoginScreen();
                  },
                ),
              );
            },
            child: Center(
              child: Text(
                'Already have an account? Log in',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: ref.watch(themeProvider) == ThemeMode.light
                      ? Colors.black87
                      : Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
