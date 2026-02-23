import 'package:flutter/material.dart';
class ScreenRedirect extends StatelessWidget {
  const ScreenRedirect({super.key});

  @override
  Widget build(BuildContext context) {
     // Navigator.pushReplacement(context, MaterialPageRoute(builder: (context){return LoginScreen();}));
    return const Center(child: CircularProgressIndicator(),);
  }
}
