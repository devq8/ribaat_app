import 'package:flutter/foundation.dart';

enum AuthStatus { unauthenticated, authenticated }

enum UserRole {
  student,
  teacher,
  admin;

  String get dashboardLocation => switch (this) {
        UserRole.student => '/dashboard/student',
        UserRole.teacher => '/dashboard/teacher',
        UserRole.admin => '/dashboard/admin',
      };

  String get arabicLabel => switch (this) {
        UserRole.student => 'طالب',
        UserRole.teacher => 'معلم',
        UserRole.admin => 'مدير',
      };
}

class AuthController extends ChangeNotifier {
  AuthController.guest()
      : _status = AuthStatus.unauthenticated,
        _role = null;

  AuthController.authenticated(UserRole role)
      : _status = AuthStatus.authenticated,
        _role = role;

  AuthStatus _status;
  UserRole? _role;

  AuthStatus get status => _status;
  UserRole? get role => _role;
  bool get isAuthenticated => _status == AuthStatus.authenticated;

  String get dashboardLocation => _role?.dashboardLocation ?? '/login';

  void signInAs(UserRole role) {
    _status = AuthStatus.authenticated;
    _role = role;
    notifyListeners();
  }

  void signOut() {
    _status = AuthStatus.unauthenticated;
    _role = null;
    notifyListeners();
  }
}
