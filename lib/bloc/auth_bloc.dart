import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'auth_event.dart';
import 'auth_state.dart';
import '../repository/auth_repository.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository authRepository;

  AuthBloc(this.authRepository) : super(AuthInitial()) {
    // Handle login
    on<LoginRequested>((event, emit) async {
      emit(AuthLoading());
      try {
        await authRepository.login(event.email, event.password);
        emit(AuthSuccess());
      } on FirebaseAuthException catch (e) {
        emit(AuthFailure(e.message ?? "Authentication failed"));
      } catch (e) {
        emit(AuthFailure("Something went wrong: $e"));
      }
    });

    // Handle signup
    on<SignupRequested>((event, emit) async {
      emit(AuthLoading());
      try {
        await authRepository.register(
          event.email,
          event.password,
          event.confirmPassword,
        );
        emit(AuthSuccess());
      } on FirebaseAuthException catch (e) {
        emit(AuthFailure(e.message ?? "Registration failed"));
      } catch (e) {
        emit(AuthFailure("Something went wrong: $e"));
      }
    });

    // Handle logout
    on<LogoutRequested>((event, emit) async {
      try {
        await authRepository.logout();
        emit(AuthInitial());
      } on FirebaseAuthException catch (e) {
        emit(AuthFailure(e.message ?? "Logout failed"));
      }
    });
  }
}
