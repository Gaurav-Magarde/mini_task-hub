import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mini_taskhub/features/auth/presentation/screens/widgets/sign_up_form.dart';

import '../../../../app_theme.dart';
import '../../auth_controller.dart';


class SignUpScreen extends ConsumerStatefulWidget {
  const SignUpScreen({super.key});

  @override
  ConsumerState<SignUpScreen> createState() => _SignUpScreen();
}

class _SignUpScreen extends ConsumerState<SignUpScreen> {
  _SignUpScreen();
  late TextEditingController nameController;
  late TextEditingController passwordController;
  late TextEditingController emailController;
  late GlobalKey<FormState> formKey;
  @override
  void initState() {
    nameController = TextEditingController();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    formKey = GlobalKey<FormState>();
    super.initState();
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 100.0),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  'Create your account',
                  style: Theme.of(
                    context,
                  ).textTheme.headlineSmall?.apply(fontWeightDelta: 2,color: ref.watch(themeProvider)==ThemeMode.light ? Colors.black87 : Colors.white),
                ),
               const  SizedBox(height: 16),
                SignUpFormWidget(nameController: nameController,formKey: formKey, emailController: emailController, passwordController: passwordController),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
