import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mini_taskhub/features/auth/auth_controller.dart';

import 'auth/screens/login_screen.dart';
import 'dashboard/screens/dashboard_screen.dart';
class ScreenRedirect extends ConsumerWidget {
  const ScreenRedirect({super.key});

  @override
  Widget build(BuildContext context,ref) {

    final authState = ref.watch(authControllerProvider);
   return authState.when(data: (data){
     final isUser = data.user;
     if(isUser==null) {
       return const LoginScreen();
     } else {
       return const DashboardScreen();
     }
   }, error: (e,s){return
     Scaffold(body: Center(child: Text('Something went wrong.',style: Theme.of(context).textTheme.headlineSmall,),));
      }, loading: ()=>Scaffold(body: Center(child: CircularProgressIndicator(),)));
  }
}
