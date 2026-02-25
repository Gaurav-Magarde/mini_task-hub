import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';

class AppTheme {
  static final ThemeData lightAppTheme = ThemeData(
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blueAccent,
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
    scaffoldBackgroundColor: Colors.white,
    textTheme: TextTheme(

    ),
    listTileTheme: ListTileThemeData(
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: Colors.blueAccent
    )
  );

  static final ThemeData darkAppTheme = ThemeData(
    bottomSheetTheme: BottomSheetThemeData(
       shadowColor: Colors.white,
      elevation: 5,
      backgroundColor: Colors.black87
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blueAccent,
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
    textTheme: TextTheme(

    ),
    listTileTheme: ListTileThemeData(

    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: Colors.blueAccent
    ),
    scaffoldBackgroundColor: Colors.black87

  );

}



class ThemeNotifier extends Notifier<ThemeMode> {
  @override
  ThemeMode build() {
    return ThemeMode.dark;
  }

  void toggleTheme() {
    state = state == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
  }
}

final themeProvider = NotifierProvider<ThemeNotifier, ThemeMode>(
  ThemeNotifier.new,
);