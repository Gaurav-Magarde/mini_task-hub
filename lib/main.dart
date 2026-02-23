import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mini_taskhub/features/auth/presentation/screens/sign_up_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'features/screen_redirect.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(url: 'https://njrwubsnbxiwmetexoyq.supabase.co', anonKey: 'sb_publishable_B39WAc37yi3fg6YRIfoZcA_AFjXGWsF');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ProviderScope(

      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.purple,
              foregroundColor: Colors.white,
              minimumSize: Size(double.infinity, 60),
              shape: RoundedRectangleBorder(),
              textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
            ),
          ),
          outlinedButtonTheme: OutlinedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blueAccent,
              foregroundColor: Colors.white,
              minimumSize: Size(double.infinity, 60),
              shape: RoundedRectangleBorder(),
              textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
            ),
          ),
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home: const SignUpScreen(),

      ),
    );
  }
}
