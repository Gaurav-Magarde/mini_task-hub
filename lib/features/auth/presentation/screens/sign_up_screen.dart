import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mini_taskhub/features/auth/presentation/screens/login_screen.dart';
import 'package:mini_taskhub/features/auth/presentation/screens/widgets/text_form_field_widget.dart';

import '../../auth_controller.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreen();
}

class _SignUpScreen extends State<SignUpScreen> {
  _SignUpScreen();
  late TextEditingController nameController;
  late TextEditingController passwordController;
  late TextEditingController emailController;
  late GlobalKey formKey;
  @override
  void initState() {
    nameController = TextEditingController();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    formKey = GlobalKey();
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
                  'Create your account',
                  style: Theme.of(
                    context,
                  ).textTheme.headlineSmall?.apply(fontWeightDelta: 2),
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

class SignUpFormWidget extends ConsumerWidget {
  const SignUpFormWidget({
    super.key,
    required this.formKey,
    required this.emailController,
    required this.nameController,
    required this.passwordController,
  });

  final GlobalKey<State<StatefulWidget>> formKey;
  final TextEditingController emailController;
  final TextEditingController nameController;
  final TextEditingController passwordController;

  @override
  Widget build(BuildContext context,ref) {
    final authController = ref.read(authControllerProvider.notifier);
    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextFormFieldWidget(
            prefixIcon: Icons.person,
            label: 'Enter your name ',
            controller: nameController,
          ),
          SizedBox(height: 16),

          TextFormFieldWidget(
            label: 'Enter email Address',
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
          SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                flex: 1,
                child: Checkbox(value: true, onChanged: (val) {}),
              ),
              Expanded(
                flex: 10,
                child: InkWell(
                  onTap: () {},
                  child: Text(
                    'I have read & agreed to Mini task Privacy Policy,Terms & condition',
                    maxLines: 3,
                    overflow: TextOverflow.visible,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          ElevatedButton(onPressed: () {
            authController.signUpWithEmail(email: emailController.text, password: passwordController.text, name: nameController.text);
          }, child: Text('Sign up')),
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
          OutlinedButton(onPressed: () {

          }, child: Text('Google')),
          SizedBox(height: 16),
          InkWell(
            onTap: (){
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context){return LoginScreen();}));
            },
            child: Center(
              child: Text(
                'Already have an account? Log in',
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
