import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mini_taskhub/features/auth/auth_controller.dart';
import 'package:mini_taskhub/features/auth/presentation/screens/login_screen.dart';
import 'package:mini_taskhub/features/dashboard/presentation/screens/dashboard_screen.dart';
class ScreenRedirect extends ConsumerWidget {
  const ScreenRedirect({super.key});

  @override
  Widget build(BuildContext context,ref) {

    final authState = ref.watch(authControllerProvider);
   return authState.when(data: (data){
     final isUser = data.user;
     print('user === > $isUser');
     if(isUser==null) {
       return LoginScreen();
     } else {
       return DashboardScreen();
     }
   }, error: (e,s){return
     Scaffold(body: Center(child: Text('Something went wrong.',style: Theme.of(context).textTheme.headlineSmall,),));
      }, loading: ()=>Scaffold(body: Center(child: CircularProgressIndicator(),)));
  }
}
