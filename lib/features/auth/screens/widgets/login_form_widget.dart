import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mini_taskhub/features/auth/auth_controller.dart';
import 'package:mini_taskhub/features/auth/screens/sign_up_screen.dart';
import 'package:mini_taskhub/features/auth/screens/widgets/text_form_field_widget.dart';
import 'package:mini_taskhub/utils/validators.dart';

import '../../../../app/app_theme.dart';
import '../../../../utils/snackbar_service.dart';
import '../../auth_state.dart';

class LoginFormWidget extends ConsumerWidget {
  const LoginFormWidget({
    required this.emailController,
    required this.passwordController,
    super.key,
  });

  final TextEditingController emailController;
  final TextEditingController passwordController;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final formKey = GlobalKey<FormState>();
    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextFormFieldWidget(
            validator: (text) {
              return TValidator.validateEmail(text);
            },
            label: 'Enter email address',
            prefixIcon: Icons.email_outlined,
            controller: emailController,
          ),
          const SizedBox(height: 16),

          Consumer(
            builder: (_, ref, _) {
              final isObsecure = ref.watch(
                authScreenStateProvider.select((S) => S.isPasswordObscure),
              );
              return TextFormFieldWidget(
                obscureText: isObsecure,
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
                    !isObsecure ? Icons.remove_red_eye : Icons.visibility_off,
                    color: Colors.grey,
                  ),
                ),
                controller: passwordController,
              );
            },
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [InkWell(onTap: () {}, child: Text('Forgot password ?'))],
          ),
          const SizedBox(height: 16),

          ElevatedButton(
            onPressed: () async {
              if (formKey.currentState!.validate()) {
                try {
                  await ref
                      .read(authControllerProvider.notifier)
                      .loginWithEmail(
                        email: emailController.text,
                        password: passwordController.text,
                      );
                  ref.invalidate(authControllerProvider);
                } catch (e) {
                  SnackBarService.showCustomSnackBar(context, e.toString());
                }
              }
            },
            child: const Text('Log in'),
          ),

          const SizedBox(height: 16),
          InkWell(
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return const SignUpScreen();
                  },
                ),
              );
            },
            child: Center(
              child: Text(
                'Don\'t have an account?Sign Up',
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
