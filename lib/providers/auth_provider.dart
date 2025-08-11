import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Représente un utilisateur connecté
class User {
  final String name;
  final String email;
  final String role;
  final String phone;
  final String avatarUrl;

  User({
    required this.name,
    required this.email,
    required this.role,
    required this.phone,
    required this.avatarUrl,
  });
}

/// État global de l'authentification
class AuthState {
  final bool isAuthenticated;
  final bool isLoading;
  final User? user;

  AuthState({
    required this.isAuthenticated,
    required this.isLoading,
    this.user,
  });

  AuthState copyWith({
    bool? isAuthenticated,
    bool? isLoading,
    User? user,
  }) {
    return AuthState(
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      isLoading: isLoading ?? this.isLoading,
      user: user ?? this.user,
    );
  }

  factory AuthState.initial() {
    return AuthState(isAuthenticated: false, isLoading: false, user: null);
  }
}

/// Notifier qui gère les actions d'authentification
class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier() : super(AuthState.initial());

  Future<void> login(String email, String password) async {
    state = state.copyWith(isLoading: true);

    try {
      // Simule une requête API
      await Future.delayed(Duration(seconds: 2));

      // Exemple de réponse simulée
      final user = User(
        name: 'Jean Dupont',
        email: email,
        role: 'client',
        phone: '123-456-7890',
        avatarUrl: '', // ou une URL réelle
      );

      state = AuthState(isAuthenticated: true, user: user, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> register(String name, String email, String password) async {
    state = state.copyWith(isLoading: true);

    try {
      // Simule une requête API
      await Future.delayed(Duration(seconds: 2));

      final user = User(
        name: name,
        email: email,
        role: 'client',
        phone: '123-456-7890',
        avatarUrl: '',
      );

      state = AuthState(isAuthenticated: true, user: user, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false);
    }
  }

  void logout() {
    state = AuthState.initial();
  }
}

/// Provider global à utiliser dans les écrans
final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier();
});