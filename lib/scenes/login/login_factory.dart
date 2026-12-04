import 'package:carteira_core/carteira_core.dart';
import 'package:flutter/material.dart';

import '../../storage/auth_storage.dart';
import 'login_coordinator.dart';
import 'login_view.dart';
import 'login_view_model.dart';

abstract final class LoginFactory {
  static Widget make({
    AuthRepository? authRepository,
    LoginCoordinator? coordinator,
  }) {
    const authStorage = AuthStorage();
    final repository = authRepository ?? InMemoryAuthRepository(storage: authStorage);
    final coord = coordinator ?? const DefaultLoginCoordinator();

    final viewModel = LoginViewModel(
      authRepository: repository,
      coordinator: coord,
    );
    return LoginView(viewModel: viewModel);
  }
}
