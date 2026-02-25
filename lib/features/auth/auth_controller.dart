import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mini_taskhub/features/auth/user_model.dart';
import 'package:mini_taskhub/features/services/supabase_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final authControllerProvider =
    AsyncNotifierProvider<AuthController, AuthControllerState>(() {
      return AuthController();
    });

class AuthController extends AsyncNotifier<AuthControllerState> {
  @override
  Future<AuthControllerState> build() async {
    final authSubscription = Supabase.instance.client.auth.onAuthStateChange.listen((data) async {
      final event = data.event;
      final session = data.session;

      if (event == AuthChangeEvent.signedIn && session != null) {
        final user = await ref.read(supabaseServiceProvider).getUser(userId: session.user.id);
        state = AsyncData(AuthControllerState(user: user));
      }
      else if (event == AuthChangeEvent.signedOut) {
        state = AsyncData(AuthControllerState(user: null));
      }
    });


    ref.onDispose(() {
      authSubscription.cancel();
    });
    final loggedUser = Supabase.instance.client.auth.currentUser;
    UserModel? user;
    if (loggedUser != null) {
      user = await ref
          .read(supabaseServiceProvider)
          .getUser(userId: loggedUser.id);
    }
    return AuthControllerState(user: user);
  }

  Future<void> loginWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      final isLogging = ref.read(
        authScreenStateProvider.select((s) => s.isUserLogging),
      );
      if (isLogging) return;
      ref.read(
        authScreenStateProvider.notifier,
      ).changeUserLogging(true);
      final user = await ref
          .read(supabaseServiceProvider)
          .loginWithEmailAndPassword(email: email, password: password);
      if (user == null) return;
      final loggedUser = await ref
          .read(supabaseServiceProvider)
          .getUser(userId: user.id);
      if (loggedUser == null) return;
      state = AsyncData(AuthControllerState(user: loggedUser));
    } catch (E) {
      rethrow;
    } finally {
      ref.read(authScreenStateProvider.notifier).changeUserLogging(false);
    }
  }

  void togglePasswordObsecure(){
    ref.read(authScreenStateProvider.notifier).togglePasswordObscure();
  }

  Future<void> signUpWithEmail({
    required String email,
    required String password,
    required String name,
  }) async {
    try {
      final isLogging = ref.read(
        authScreenStateProvider.select((s) => s.isUserLogging),
      );
      if (isLogging) return;
      ref.read(authScreenStateProvider.notifier).changeUserLogging(true);
      final user = await ref
          .read(supabaseServiceProvider)
          .signUpWithEmailAndPassword(email: email, password: password);
      if (user == null) return;
      final loggedUser = UserModel(id: user.id, name: name, email: email);
      await ref.read(supabaseServiceProvider).saveUser(user: loggedUser);
      state = AsyncData(AuthControllerState(user: loggedUser));
    } catch (e) {
      rethrow;
    } finally {
      ref.read(authScreenStateProvider.notifier).changeUserLogging(false);
    }
  }

  Future<void> logOut() async {
    await ref.read(supabaseServiceProvider).signOut();

    state = AsyncData(AuthControllerState(user: null));
  }
}

class AuthControllerState {
  final UserModel? user;
  AuthControllerState({required this.user});
}

final authScreenStateProvider = NotifierProvider(() {
  return AuthScreenNotifier();
});

class AuthScreenNotifier extends Notifier<AuthScreenState> {
  @override
  AuthScreenState build() {
    return AuthScreenState(isPasswordObscure: false, isUserLogging: false);
  }

  void changePasswordObscure(bool changeTO) {
    state = state.copyWith(isPasswordObscure: changeTO);
  }

  void changeUserLogging(bool changeTo) {
    state = state.copyWith(isUserLogging: changeTo);
  }

  void togglePasswordObscure() {
    state = state.copyWith(isPasswordObscure: !state.isPasswordObscure);
  }
}

class AuthScreenState {
  final bool isUserLogging;
  final bool isPasswordObscure;

  AuthScreenState({
    required this.isPasswordObscure,
    required this.isUserLogging,
  });

  AuthScreenState copyWith({bool? isUserLogging, bool? isPasswordObscure}) {
    return AuthScreenState(
      isPasswordObscure: isPasswordObscure ?? this.isPasswordObscure,
      isUserLogging: isUserLogging ?? this.isUserLogging,
    );
  }
}
