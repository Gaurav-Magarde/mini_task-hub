import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mini_taskhub/features/auth/user_model.dart';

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
