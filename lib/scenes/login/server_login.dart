import 'package:carteira_core/carteira_core.dart';
import 'package:flutter/foundation.dart';

abstract interface class ServerLogin {
  Future<Result<bool>> fetchLogin({required String email, required String password});
}

class LoginMockServer implements ServerLogin {
  const LoginMockServer({this.delay = const Duration(milliseconds: 800)});

  static const defaultEmail = 'ana@bettercash.dev';
  static const defaultPassword = '123456';
  final Duration delay;

  @override
  Future<Result<bool>> fetchLogin({required String email, required String password}) async {
    await Future<void>.delayed(delay);

    final cleanEmail = email.trim().toLowerCase();
    if (cleanEmail.isEmpty || password.isEmpty) {
      return const Failure(ValidationError({}, detail: 'E-mail e senha são obrigatórios.'));
    }

    final isValidUser = (cleanEmail == 'ana@bettercash.dev' ||
            cleanEmail == 'ana@carteira.dev' ||
            cleanEmail == 'bruno@bettercash.dev') &&
        password == defaultPassword;

    if (!isValidUser) {
      return const Failure(UnauthorizedError(invalidCredentials: true));
    }

    return const Ok(true);
  }
}

class LoginServer implements ServerLogin {
  LoginServer({ApiClient? client})
      : client = client ?? ApiClient(baseUrl: baseURL);

  static String get baseURL => !kIsWeb && defaultTargetPlatform == TargetPlatform.android
      ? 'http://10.0.2.2:8080'
      : 'http://localhost:8080';

  final ApiClient client;

  @override
  Future<Result<bool>> fetchLogin({required String email, required String password}) async {
    final result = await client.post('/auth/login', body: {'email': email, 'password': password});

    return switch (result) {
      Ok() => const Ok(true),
      Failure(:final error) => Failure(error),
    };
  }
}
