import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mini_taskhub/features/auth/auth_controller.dart';
import 'package:mini_taskhub/features/auth/presentation/screens/sign_up_screen.dart';
import 'package:mini_taskhub/features/auth/presentation/screens/widgets/text_form_field_widget.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  _LoginScreenState();

  late TextEditingController emailController;
  late TextEditingController passwordController;
  late GlobalKey formKey;
  @override
  void initState() {
    emailController = TextEditingController();
    passwordController = TextEditingController();
    formKey = GlobalKey();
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
    return Scaffold(
      backgroundColor: Colors.white,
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
                  'Welcome Back!',
                  style: Theme.of(
                    context,
                  ).textTheme.headlineSmall?.apply(fontWeightDelta: 2),
                ),
                SizedBox(height: 16),
                Form(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextFormFieldWidget(
                        label: 'Enter email address',
                        prefixIcon: Icons.email_outlined,
                        controller: emailController,
                      ),
                      SizedBox(height: 16),

                      TextFormFieldWidget(
                        label: 'Enter your password',
                        prefixIcon: Icons.lock_outline,
                        suffix: InkWell(
                          onTap: () {},
                          child: Icon(Icons.remove_red_eye, color: Colors.grey),
                        ),
                        controller: passwordController,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          InkWell(
                            onTap: () {},
                            child: Text('Forgot password ?'),
                          ),
                        ],
                      ),
                      SizedBox(height: 16),

                      ElevatedButton(onPressed: () {
                        ref
                            .read(authControllerProvider.notifier)
                            .loginWithEmail(
                          email: emailController.text,
                          password: passwordController.text,
                        );
                      }, child: Text('Log in')),
                      SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: Divider(thickness: 2, color: Colors.grey),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12.0,
                            ),
                            child: Text(' or continue with '),
                          ),
                          Expanded(
                            child: Divider(thickness: 1, color: Colors.grey),
                          ),
                        ],
                      ),
                      SizedBox(height: 16),
                      OutlinedButton(
                        onPressed: () {

                        },
                        child: Text('Google'),
                      ),
                      SizedBox(height: 16),
                      InkWell(
                        onTap: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) {
                                return SignUpScreen();
                              },
                            ),
                          );
                        },
                        child: Center(
                          child: Text(
                            'Don\'t have an account?Sign Up',
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
