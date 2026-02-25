import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mini_taskhub/app/app_theme.dart';
import 'package:mini_taskhub/utils/constants/API/api_keys.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'features/screen_redirect.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(url: ApiKeys.url, anonKey: ApiKeys.anon_key);
  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context,ref) {
    final currentTheme = ref.watch(themeProvider);
    return MaterialApp(
      themeMode: currentTheme,
      debugShowCheckedModeBanner: false,
      title: 'Mini Task Hub',
      theme: AppTheme.lightAppTheme,
      darkTheme: AppTheme.darkAppTheme,
      home: const ScreenRedirect(),
    
    );
  }
}
