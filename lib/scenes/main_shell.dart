import 'package:carteira_core/carteira_core.dart';
import 'package:flutter/material.dart';

import '../main.dart';
import 'historico/historico_factory.dart';
import 'home/home_factory.dart';
import 'lancamentos/lancamentos_factory.dart';
import 'profile/profile_factory.dart';

/// Main Application Shell managing active scene tabs and shared repositories.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentTabIndex = 0;

  final _userRepo = InMemoryUserRepository(user: SampleData.userAna);
  final _authRepo = InMemoryAuthRepository();
  final _transactionRepo = InMemoryTransactionRepository();
  late final _dashboardRepo = InMemoryDashboardRepository(
    transactionRepository: _transactionRepo,
  );

  void _onNavigateTab(int index) {
    setState(() => _currentTabIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return switch (_currentTabIndex) {
      0 => HomeFactory.create(
          dashboardRepository: _dashboardRepo,
          themeNotifier: themeModeNotifier,
          onNavigateTab: _onNavigateTab,
        ),
      1 => LancamentosFactory.create(
          transactionRepository: _transactionRepo,
          onNavigateTab: _onNavigateTab,
        ),
      2 => HistoricoFactory.create(
          transactionRepository: _transactionRepo,
          onNavigateTab: _onNavigateTab,
        ),
      3 => ProfileFactory.create(
          userRepository: _userRepo,
          authRepository: _authRepo,
          onNavigateTab: _onNavigateTab,
        ),
      _ => HomeFactory.create(
          dashboardRepository: _dashboardRepo,
          themeNotifier: themeModeNotifier,
          onNavigateTab: _onNavigateTab,
        ),
    };
  }
}
