import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mini_taskhub/features/auth/auth_controller.dart';
import 'package:mini_taskhub/features/auth/screens/sign_up_screen.dart';
import 'package:mini_taskhub/features/auth/screens/widgets/login_form_widget.dart';
import 'package:mini_taskhub/features/auth/screens/widgets/text_form_field_widget.dart';
import 'package:mini_taskhub/utils/validators.dart';

import '../../../app/app_theme.dart';
import '../../../utils/snackbar_service.dart';
import '../auth_state.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  _LoginScreenState();

  late TextEditingController emailController;
  late TextEditingController passwordController;
  late GlobalKey<FormState> formKey;
  @override
  void initState() {
    emailController = TextEditingController();
    passwordController = TextEditingController();
    formKey = GlobalKey<FormState>();
    super.initState();
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isLogging = ref.watch(
      authScreenStateProvider.select((S) => S.isUserLogging),
    );
    return Scaffold(
      body: isLogging ? Center(child: CircularProgressIndicator(),) :SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 100.0),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  'Welcome Back!',
                  style: Theme.of(
                    context,
                  ).textTheme.headlineSmall?.apply(fontWeightDelta: 2,color: ref.watch(themeProvider)==ThemeMode.light ? Colors.black87 : Colors.white),
                ),
                const SizedBox(height: 16),
                LoginFormWidget(emailController: emailController,passwordController:passwordController,)
              ],
            ),
          ),
        ),
      ),
    );
  }
}

