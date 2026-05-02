import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../data/services/auth_service.dart';
import '../../data/models/user_model.dart';
import '../../core/constants/api_constants.dart';

final dioProvider = Provider<Dio>((ref) {
  final dio = Dio(BaseOptions(
    baseUrl: ApiConstants.baseUrl,
    connectTimeout: const Duration(seconds: 30),
    receiveTimeout: const Duration(seconds: 30),
    headers: {'Content-Type': 'application/json'},
  ));
  dio.interceptors.add(InterceptorsWrapper(
    onRequest: (options, handler) async {
      final storage = ref.read(authServiceProvider).storage;
      final token = await storage.read(key: 'access_token');
      if (token != null) {
        options.headers['Authorization'] = 'Bearer $token';
      }
      return handler.next(options);
    },
  ));
  return dio;
});

final authServiceProvider = Provider<AuthService>((ref) {
  return AuthService(storage: const FlutterSecureStorage());
});

final authStateProvider = AsyncNotifierProvider<AuthNotifier, AuthState>(
  AuthNotifier.new,
);

class AuthState {
  final UserModel? user;
  final bool isAuthenticated;
  final bool isAdmin;

  AuthState({this.user, this.isAuthenticated = false, this.isAdmin = false});

  AuthState copyWith({UserModel? user, bool? isAuthenticated, bool? isAdmin}) {
    return AuthState(
      user: user ?? this.user,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      isAdmin: isAdmin ?? this.isAdmin,
    );
  }
}

class AuthNotifier extends AsyncNotifier<AuthState> {
  @override
  Future<AuthState> build() async {
    return AuthState();
  }

  Future<void> login(String email, String password) async {
    state = const AsyncValue.loading();
    try {
      final authService = ref.read(authServiceProvider);
      final response = await authService.login(email, password);
      final token = response.data['token'] ?? response.data['access_token'];
      await authService.saveToken(token);

      final userResponse = await authService.getMe();
      final user = UserModel.fromJson(userResponse.data['user'] ?? userResponse.data);

      state = AsyncValue.data(AuthState(
        user: user,
        isAuthenticated: true,
        isAdmin: user.role?.toLowerCase() == 'admin',
      ));
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> register(String email, String password, String fullName) async {
    state = const AsyncValue.loading();
    try {
      final authService = ref.read(authServiceProvider);
      await authService.register(email, password, fullName);
      await login(email, password);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> checkAuth() async {
    try {
      final authService = ref.read(authServiceProvider);
      final token = await authService.getToken();
      if (token == null) {
        state = AsyncValue.data(AuthState());
        return;
      }
      final response = await authService.getMe();
      final user = UserModel.fromJson(response.data['user'] ?? response.data);
      state = AsyncValue.data(AuthState(
        user: user,
        isAuthenticated: true,
        isAdmin: user.role?.toLowerCase() == 'admin',
      ));
    } catch (e) {
      state = AsyncValue.data(AuthState());
    }
  }

  Future<void> logout() async {
    final authService = ref.read(authServiceProvider);
    await authService.deleteToken();
    state = AsyncValue.data(AuthState());
  }
}
