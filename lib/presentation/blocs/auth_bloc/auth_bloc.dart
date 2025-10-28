import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../domain/entities/user_entity.dart';
import '../../../domain/usecases/auth_usecase.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthUseCase _authUseCase;

  AuthBloc(this._authUseCase) : super(const AuthInitial()) {
    on<AuthLoginRequested>(_onLoginRequested);
    on<AuthRegisterRequested>(_onRegisterRequested);
    on<AuthLogoutRequested>(_onLogoutRequested);
    on<AuthGetCurrentUser>(_onGetCurrentUser);
    on<AuthUpdateProfile>(_onUpdateProfile);
    on<AuthChangePassword>(_onChangePassword);
    on<AuthForgotPassword>(_onForgotPassword);
    on<AuthCheckStatus>(_onCheckStatus);
  }

  Future<void> _onLoginRequested(
    AuthLoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    final result = await _authUseCase.login(event.email, event.password);
    
    result.fold(
      (failure) => emit(AuthError(failure)),
      (user) => emit(AuthAuthenticated(user)),
    );
  }

  Future<void> _onRegisterRequested(
    AuthRegisterRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    final result = await _authUseCase.register(
      event.name,
      event.email,
      event.password,
      event.farmInfo,
    );
    
    result.fold(
      (failure) => emit(AuthError(failure)),
      (user) => emit(AuthAuthenticated(user)),
    );
  }

  Future<void> _onLogoutRequested(
    AuthLogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    final result = await _authUseCase.logout();
    
    result.fold(
      (failure) => emit(AuthError(failure)),
      (_) => emit(const AuthUnauthenticated()),
    );
  }

  Future<void> _onGetCurrentUser(
    AuthGetCurrentUser event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    final result = await _authUseCase.getCurrentUser();
    
    result.fold(
      (failure) => emit(const AuthUnauthenticated()),
      (user) => emit(AuthAuthenticated(user)),
    );
  }

  Future<void> _onUpdateProfile(
    AuthUpdateProfile event,
    Emitter<AuthState> emit,
  ) async {
    final currentState = state;
    if (currentState is AuthAuthenticated) {
      emit(const AuthLoading());
      final result = await _authUseCase.updateProfile(event.user);
      
      result.fold(
        (failure) => emit(AuthError(failure)),
        (updatedUser) => emit(AuthAuthenticated(updatedUser)),
      );
    }
  }

  Future<void> _onChangePassword(
    AuthChangePassword event,
    Emitter<AuthState> emit,
  ) async {
    final currentState = state;
    if (currentState is AuthAuthenticated) {
      emit(const AuthLoading());
      final result = await _authUseCase.changePassword(
        event.currentPassword,
        event.newPassword,
      );
      
      result.fold(
        (failure) => emit(AuthError(failure)),
        (_) => emit(const AuthPasswordChanged()),
      );
    }
  }

  Future<void> _onForgotPassword(
    AuthForgotPassword event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    final result = await _authUseCase.forgotPassword(event.email);
    
    result.fold(
      (failure) => emit(AuthError(failure)),
      (_) => emit(const AuthPasswordResetSent()),
    );
  }

  Future<void> _onCheckStatus(
    AuthCheckStatus event,
    Emitter<AuthState> emit,
  ) async {
    final isLoggedIn = await _authUseCase.isLoggedIn();
    if (isLoggedIn) {
      add(const AuthGetCurrentUser());
    } else {
      emit(const AuthUnauthenticated());
    }
  }
}