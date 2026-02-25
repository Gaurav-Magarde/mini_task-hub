import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mini_taskhub/app_theme.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'features/screen_redirect.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(url: 'https://njrwubsnbxiwmetexoyq.supabase.co', anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im5qcnd1YnNuYnhpd21ldGV4b3lxIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzE4NDE2NzAsImV4cCI6MjA4NzQxNzY3MH0.vHBYG01OjrkB51BjQcllyc41BKKBAtxZBIreGyqnlr4');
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
