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
    final loggedUser = Supabase.instance.client.auth.currentUser;
    print(loggedUser?.id);
    UserModel? user;
    if(loggedUser!=null) user = await ref.read(supabaseServiceProvider).getUser(userId:loggedUser.id);
    return AuthControllerState(user: user);
  }

  Future<void> loginWithEmail({
    required String email,
    required String password,
  }) async {
    final user = await ref
        .read(supabaseServiceProvider)
        .loginWithEmailAndPassword(email: email, password: password);
    if(user==null) return;
    final loggedUser =await ref
        .read(supabaseServiceProvider)
        .getUser(userId: user.id);
    if(loggedUser==null) return;
    state = AsyncData(AuthControllerState(user: loggedUser));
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
     final loggedUser = UserModel(id: user.id, name: name, email: email);
     await ref.read(supabaseServiceProvider)
          .saveUser(user: loggedUser);
     state = AsyncData(AuthControllerState(user: loggedUser));
    } catch (e) {
      print('${e.toString()} email $email');
    }
  }

  Future<void> logOut() async {
    await ref.read(supabaseServiceProvider)
        .signOut();

    state = AsyncData(AuthControllerState(user: null));
  }
}

class AuthControllerState{
  final UserModel? user;
  AuthControllerState({required this.user});
}