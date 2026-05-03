import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../data/models/user_model.dart';
import '../../data/services/api_service.dart';

class AuthState {
  final UserModel? user;
  final bool isAuthenticated;
  final bool isAdmin;
  final bool isInitialized;
  final bool isLoading;
  final String? error;

  const AuthState({
    this.user,
    this.isAuthenticated = false,
    this.isAdmin = false,
    this.isInitialized = false,
    this.isLoading = false,
    this.error,
  });

  AuthState copyWith({
    UserModel? user,
    bool? isAuthenticated,
    bool? isAdmin,
    bool? isInitialized,
    bool? isLoading,
    String? error,
  }) {
    return AuthState(
      user: user ?? this.user,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      isAdmin: isAdmin ?? this.isAdmin,
      isInitialized: isInitialized ?? this.isInitialized,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

class AuthNotifier extends StateNotifier<AuthState> {
  final ApiService _api;
  final FlutterSecureStorage _storage;

  AuthNotifier(AuthNotifierDependencies deps) : _api = deps.api, _storage = deps.storage, super(const AuthState()) {
    _checkAuth();
  }

  Future<void> _checkAuth() async {
    debugPrint('[Auth] _checkAuth: starting');
    state = state.copyWith(isLoading: true);
    try {
      final token = await _storage.read(key: 'auth_token');
      debugPrint('[Auth] _checkAuth: token found = ${token != null}');
      if (token != null) {
        _api.setToken(token);
        debugPrint('[Auth] _checkAuth: calling /auth/me');
        final response = await _api.get('/auth/me');
        debugPrint('[Auth] _checkAuth: response = ${response.data}');
        final user = UserModel.fromJson(response.data['user'] ?? response.data);
        debugPrint('[Auth] _checkAuth: user = ${user.email}, role = ${user.role}');
        state = AuthState(
          user: user,
          isAuthenticated: true,
          isAdmin: user.role?.toLowerCase() == 'admin',
          isInitialized: true,
        );
        debugPrint('[Auth] _checkAuth: done, isAuthenticated = true, isInitialized = true');
      } else {
        debugPrint('[Auth] _checkAuth: no token, setting isInitialized = true');
        state = const AuthState(isInitialized: true);
      }
    } catch (e, st) {
      debugPrint('[Auth] _checkAuth: error = $e, stack = $st');
      await _storage.delete(key: 'auth_token');
      debugPrint('[Auth] _checkAuth: cleared token, setting isInitialized = true');
      state = const AuthState(isInitialized: true);
    }
  }

  Future<bool> login(String email, String password) async {
    debugPrint('[Auth] login: email = $email');
    state = state.copyWith(isLoading: true, error: null);
    try {
      debugPrint('[Auth] login: calling POST /auth/login');
      final response = await _api.post('/auth/login', data: {'email': email, 'password': password});
      debugPrint('[Auth] login: response = ${response.data}');
      final token = response.data['token'] ?? response.data['access_token'];
      debugPrint('[Auth] login: token = ${token != null}');
      await _storage.write(key: 'auth_token', value: token);
      _api.setToken(token);
      final user = UserModel.fromJson(response.data['user'] ?? response.data);
      debugPrint('[Auth] login: user = ${user.email}');
      state = AuthState(
        user: user,
        isAuthenticated: true,
        isAdmin: user.role?.toLowerCase() == 'admin',
        isInitialized: true,
      );
      debugPrint('[Auth] login: success, isAuthenticated = true');
      return true;
    } catch (e, st) {
      debugPrint('[Auth] login: error = $e, stack = $st');
      state = state.copyWith(isLoading: false, error: e.toString());
      return false;
    }
  }

  Future<bool> register(String email, String password, String fullName) async {
    debugPrint('[Auth] register: email = $email, fullName = $fullName');
    state = state.copyWith(isLoading: true, error: null);
    try {
      debugPrint('[Auth] register: calling POST /auth/register');
      final response = await _api.post('/auth/register', data: {
        'fullName': fullName,
        'email': email,
        'password': password,
      });
      debugPrint('[Auth] register: response = ${response.data}');
      final token = response.data['token'] ?? response.data['access_token'];
      debugPrint('[Auth] register: token = ${token != null}');
      await _storage.write(key: 'auth_token', value: token);
      _api.setToken(token);
      final user = UserModel.fromJson(response.data['user'] ?? response.data);
      debugPrint('[Auth] register: user = ${user.email}');
      state = AuthState(
        user: user,
        isAuthenticated: true,
        isAdmin: user.role?.toLowerCase() == 'admin',
        isInitialized: true,
      );
      debugPrint('[Auth] register: success');
      return true;
    } catch (e, st) {
      debugPrint('[Auth] register: error = $e, stack = $st');
      state = state.copyWith(isLoading: false, error: e.toString());
      return false;
    }
  }

  Future<void> logout() async {
    debugPrint('[Auth] logout: clearing token');
    await _storage.delete(key: 'auth_token');
    _api.setToken(null);
    state = const AuthState(isInitialized: true);
    debugPrint('[Auth] logout: done');
  }
}

final apiServiceProvider = Provider<ApiService>((ref) => ApiService());

final secureStorageProvider = Provider<FlutterSecureStorage>((ref) => const FlutterSecureStorage());

class AuthNotifierDependencies {
  final ApiService api;
  final FlutterSecureStorage storage;
  AuthNotifierDependencies({required this.api, required this.storage});
}

final authStateProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier(AuthNotifierDependencies(
    api: ref.read(apiServiceProvider),
    storage: ref.read(secureStorageProvider),
  ));
});
