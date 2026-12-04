import 'package:flutter/material.dart';

import '../main_shell.dart';

abstract interface class LoginCoordinator {
  void navigateToHome(BuildContext context);
}

class DefaultLoginCoordinator implements LoginCoordinator {
  const DefaultLoginCoordinator();

  @override
  void navigateToHome(BuildContext context) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const MainShell()),
    );
  }
}
