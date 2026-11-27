import 'package:carteira_core/carteira_core.dart';
import 'package:flutter/material.dart';

import 'profile_coordinator.dart';
import 'profile_view.dart';
import 'profile_view_model.dart';

/// Single Factory instantiation entry point for Profile Scene.
abstract final class ProfileFactory {
  static Widget create({
    UserRepository? userRepository,
    AuthRepository? authRepository,
    ProfileCoordinator? coordinator,
    ValueChanged<int>? onNavigateTab,
  }) {
    final userRepo = userRepository ?? InMemoryUserRepository(user: SampleData.userAna);
    final authRepo = authRepository ?? InMemoryAuthRepository();
    final coord = coordinator ?? ProfileCoordinator(onNavigateTab: onNavigateTab);
    final viewModel = ProfileViewModel(
      userRepository: userRepo,
      authRepository: authRepo,
    );

    return ProfileView(
      viewModel: viewModel,
      coordinator: coord,
    );
  }
}
