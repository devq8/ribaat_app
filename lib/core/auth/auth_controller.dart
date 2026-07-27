import 'package:flutter/foundation.dart';

import '../api/ribaat_api.dart';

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
        _role = null,
        _user = null,
        _accessToken = null,
        _refreshToken = null;

  AuthController.authenticated(UserRole role)
      : _status = AuthStatus.authenticated,
        _role = role,
        _user = null,
        _accessToken = null,
        _refreshToken = null;

  AuthStatus _status;
  UserRole? _role;
  RibaatUser? _user;
  String? _accessToken;
  String? _refreshToken;

  AuthStatus get status => _status;
  UserRole? get role => _role;
  RibaatUser? get user => _user;
  String? get accessToken => _accessToken;
  String? get refreshToken => _refreshToken;
  bool get isAuthenticated => _status == AuthStatus.authenticated;

  String get dashboardLocation => _role?.dashboardLocation ?? '/login';

  void signInAs(UserRole role) {
    _status = AuthStatus.authenticated;
    _role = role;
    notifyListeners();
  }

  void signInWithSession(AuthSession session) {
    _status = AuthStatus.authenticated;
    _role = UserRoleX.fromApiValue(session.user.role);
    _user = session.user;
    _accessToken = session.accessToken;
    _refreshToken = session.refreshToken;
    notifyListeners();
  }

  void signOut() {
    _status = AuthStatus.unauthenticated;
    _role = null;
    _user = null;
    _accessToken = null;
    _refreshToken = null;
    notifyListeners();
  }
}

extension UserRoleX on UserRole {
  static UserRole fromApiValue(String value) {
    return switch (value.trim().toLowerCase()) {
      'admin' || 'staff' => UserRole.admin,
      'teacher' => UserRole.teacher,
      _ => UserRole.student,
    };
  }
}
