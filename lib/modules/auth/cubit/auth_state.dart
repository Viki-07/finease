import 'package:equatable/equatable.dart';

enum UserRole { user, ca }

abstract class AuthState extends Equatable {
  const AuthState();
  @override
  List<Object?> get props => [];
}

class UnauthenticatedState extends AuthState {
  const UnauthenticatedState();
}

class AuthenticatingState extends AuthState {
  const AuthenticatingState();
}

class AuthenticatedState extends AuthState {
  final UserRole role;
  const AuthenticatedState(this.role);
  @override
  List<Object?> get props => [role];
}
