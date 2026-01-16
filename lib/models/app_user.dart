class AppUser {
  final String id;
  final bool isAuthenticated;
  final DateTime loginTime;
  
  AppUser({
    required this.id,
    required this.isAuthenticated,
    required this.loginTime,
  });
  
  factory AppUser.guest() {
    return AppUser(
      id: 'guest',
      isAuthenticated: false,
      loginTime: DateTime.now(),
    );
  }
  
  factory AppUser.authenticated(String id) {
    return AppUser(
      id: id,
      isAuthenticated: true,
      loginTime: DateTime.now(),
    );
  }
  
  AppUser copyWith({
    String? id,
    bool? isAuthenticated,
    DateTime? loginTime,
  }) {
    return AppUser(
      id: id ?? this.id,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      loginTime: loginTime ?? this.loginTime,
    );
  }
}