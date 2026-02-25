import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mini_taskhub/features/auth/auth_controller.dart';
import 'package:mini_taskhub/features/auth/presentation/screens/sign_up_screen.dart';
import 'package:mini_taskhub/features/auth/presentation/screens/widgets/text_form_field_widget.dart';
import 'package:mini_taskhub/validators.dart';

import '../../../../app_theme.dart';
import '../../../../utils.dart';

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
                SizedBox(height: 16),
                Form(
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
                      SizedBox(height: 16),

                      Consumer(
                        builder:(_,ref,_){
                          final isObsecure = ref.watch(authScreenStateProvider.select((S)=>S.isPasswordObscure));
                          return TextFormFieldWidget(
                            obscureText: isObsecure,
                            validator: (text) {
                              return TValidator.validatePassword(text);
                            },
                            label: 'Enter your password',
                            prefixIcon: Icons.lock_outline,
                            suffix: InkWell(
                              onTap: () {
                                ref.read(authControllerProvider.notifier).togglePasswordObsecure();
                              },
                              child: Icon(!isObsecure ? Icons.remove_red_eye : Icons.visibility_off, color: Colors.grey),
                            ),
                            controller: passwordController,
                          );
                        },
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
                              SnackBarService.showCustomSnackBar(
                                context,
                                e.toString(),
                              );
                            }
                          }
                        },
                        child: Text('Log in'),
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
                            textAlign: TextAlign.center,style: TextStyle(color: ref.watch(themeProvider)==ThemeMode.light ? Colors.black87 : Colors.white),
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
