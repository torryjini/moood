import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../repos/auth_repository.dart';

class AuthViewModel extends StateNotifier<AsyncValue<void>> {
  final AuthRepository _repo;

  AuthViewModel(this._repo) : super(const AsyncData(null));

  Future<void> login(String email, String password) async {
    state = const AsyncLoading();
    try {
      await _repo.login(email, password);
      state = const AsyncData(null);
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }

  Future<void> signUp(String email, String password) async {
    state = const AsyncLoading();
    try {
      await _repo.signUp(email, password);
      state = const AsyncData(null);
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }
}

final authViewModelProvider =
    StateNotifierProvider<AuthViewModel, AsyncValue<void>>(
  (ref) => AuthViewModel(ref.read(authRepositoryProvider)),
);
