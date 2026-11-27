import 'package:carteira_core/carteira_core.dart';
import '../../common/viewmodel/base_view_model.dart';

/// ViewModel for the Profile Scene managing user profile data, editing and logout.
class ProfileViewModel extends BaseViewModel {
  ProfileViewModel({
    required this.userRepository,
    required this.authRepository,
  });

  final UserRepository userRepository;
  final AuthRepository authRepository;

  User? _user;
  int _currentTabIndex = 3; // Default 'Perfil' tab

  // Getters
  User? get user => _user;
  int get currentTabIndex => _currentTabIndex;

  String get userName => _user?.name ?? 'Ana Costa';
  String get userEmail => _user?.email ?? 'ana.costa@email.com';
  String? get avatarUrl => _user?.avatarUrl;

  /// Fetches profile user data from repository.
  Future<void> loadData() async {
    setLoading(true);
    clearError();

    final result = await userRepository.getProfile();

    result.when(
      ok: (userData) {
        _user = userData;
        setLoading(false);
      },
      failure: (error) {
        setError(error.message);
        setLoading(false);
      },
    );
  }

  /// Updates profile user name and avatar.
  Future<bool> updateProfile({required String name, String? avatarUrl}) async {
    setLoading(true);
    clearError();

    final result = await userRepository.updateProfile(
      name: name,
      avatarUrl: avatarUrl,
    );

    return result.when(
      ok: (updatedUser) {
        _user = updatedUser;
        setLoading(false);
        return true;
      },
      failure: (error) {
        setError(error.message);
        setLoading(false);
        return false;
      },
    );
  }

  /// Performs user logout.
  Future<bool> logout() async {
    setLoading(true);
    final result = await authRepository.logout();
    setLoading(false);
    return result.isOk;
  }

  /// Updates active tab index.
  void setTabIndex(int index) {
    if (_currentTabIndex != index) {
      _currentTabIndex = index;
      notifyListeners();
    }
  }
}
