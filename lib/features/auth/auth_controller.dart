import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mini_taskhub/features/auth/user_model.dart';
import 'package:mini_taskhub/features/services/supabase_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final authControllerProvider = AsyncNotifierProvider<AuthController, AuthControllerState>(() {
  return AuthController();
});

class AuthController extends AsyncNotifier<AuthControllerState> {
  @override
  Future<AuthControllerState> build() async {
    final loggedUser = await Supabase.instance.client.auth.currentUser;
    UserModel? user;
    if(loggedUser!=null) user = await ref.read(supabaseServiceProvider).getUser(userId:loggedUser.id);
    return AuthControllerState(user: user);
  }

  Future<void> loginWithEmail({
    required String email,
    required String password,
  }) async {
    await ref
        .read(supabaseServiceProvider)
        .loginWithEmailAndPassword(email: email, password: password);
  }

  Future<void> signUpWithEmail({
    required String email,
    required String password,
    required String name,

  }) async {
    try {
     final user =  await ref.read(supabaseServiceProvider)
          .signUpWithEmailAndPassword(email: email, password: password);
     if(user==null) return;
     await ref.read(supabaseServiceProvider)
          .saveUser(email: email, name: name,id: user.id);

    } catch (e) {
      print('${e.toString()} email $email');
    }
  }
}

class AuthControllerState{
  final UserModel? user;
  AuthControllerState({required this.user});
}