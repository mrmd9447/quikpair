// lib/presentation/providers/auth_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quikpair/data/models/user_model.dart';
import 'package:quikpair/data/repositories/auth_repository.dart';

final authRepositoryProvider = Provider((ref) => AuthRepository());

// Auth state notifier
class AuthNotifier extends StateNotifier<AsyncValue<UserModel?>> {
  final AuthRepository authRepository;

  AuthNotifier(this.authRepository) : super(AsyncValue.data(authRepository.getCurrentUser()));

  Future<void> login(String email, String password) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => authRepository.login(
      email: email,
      password: password,
    ));
  }

  Future<void> register(String email, String password, String name, String businessName) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => authRepository.register(
      email: email,
      password: password,
      name: name,
      businessName: businessName,
    ));
  }

  Future<void> logout() async {
    state = const AsyncValue.loading();
    try {
      await authRepository.logout();
      state = const AsyncValue.data(null);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  bool isLoggedIn() {
    return state.maybeWhen(
      data: (user) => user != null,
      orElse: () => false,
    );
  }

  UserModel? getUser() {
    return state.maybeWhen(
      data: (user) => user,
      orElse: () => null,
    );
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, AsyncValue<UserModel?>>((ref) {
  final authRepository = ref.watch(authRepositoryProvider);
  return AuthNotifier(authRepository);
});

// Additional providers
final isLoggedInProvider = Provider((ref) {
  return ref.watch(authProvider).maybeWhen(
    data: (user) => user != null,
    orElse: () => false,
  );
});

final currentUserProvider = Provider((ref) {
  return ref.watch(authProvider).maybeWhen(
    data: (user) => user,
    orElse: () => null,
  );
});
