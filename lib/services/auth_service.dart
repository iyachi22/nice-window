import '../models/app_user.dart';
import '../utils/constants.dart';

class AuthService {
  static AppUser? _currentUser;
  
  /// Validates the provided access key against the stored admin key
  Future<bool> validateKey(String inputKey) async {
    // Simulate network delay for realistic behavior
    await Future.delayed(const Duration(milliseconds: 500));
    
    return inputKey.trim() == AppConfig.adminKey;
  }
  
  /// Authenticates user with the provided key
  Future<bool> authenticate(String inputKey) async {
    final isValid = await validateKey(inputKey);
    
    if (isValid) {
      _currentUser = AppUser.authenticated('admin');
      return true;
    }
    
    return false;
  }
  
  /// Checks if user is currently authenticated
  bool isAuthenticated() {
    return _currentUser?.isAuthenticated ?? false;
  }
  
  /// Gets the current user
  AppUser? getCurrentUser() {
    return _currentUser;
  }
  
  /// Logs out the current user
  void logout() {
    _currentUser = AppUser.guest();
  }
}