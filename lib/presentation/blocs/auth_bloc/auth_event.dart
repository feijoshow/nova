part of 'auth_bloc.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object> get props => [];
}

class AuthLoginRequested extends AuthEvent {
  final String email;
  final String password;

  const AuthLoginRequested({
    required this.email,
    required this.password,
  });

  @override
  List<Object> get props => [email, password];
}

class AuthRegisterRequested extends AuthEvent {
  final String name;
  final String email;
  final String password;
  final FarmInfoEntity farmInfo;

  const AuthRegisterRequested({
    required this.name,
    required this.email,
    required this.password,
    required this.farmInfo,
  });

  @override
  List<Object> get props => [name, email, password, farmInfo];
}

class AuthLogoutRequested extends AuthEvent {
  const AuthLogoutRequested();
}

class AuthGetCurrentUser extends AuthEvent {
  const AuthGetCurrentUser();
}

class AuthUpdateProfile extends AuthEvent {
  final UserEntity user;

  const AuthUpdateProfile(this.user);

  @override
  List<Object> get props => [user];
}

class AuthChangePassword extends AuthEvent {
  final String currentPassword;
  final String newPassword;

  const AuthChangePassword({
    required this.currentPassword,
    required this.newPassword,
  });

  @override
  List<Object> get props => [currentPassword, newPassword];
}

class AuthForgotPassword extends AuthEvent {
  final String email;

  const AuthForgotPassword(this.email);

  @override
  List<Object> get props => [email];
}

class AuthCheckStatus extends AuthEvent {
  const AuthCheckStatus();
}