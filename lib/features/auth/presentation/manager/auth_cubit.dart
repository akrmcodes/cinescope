import 'package:cinescope/core/services/prefs_service.dart';
import 'package:cinescope/features/auth/data/repos/auth_repo.dart';
import 'package:cinescope/features/auth/presentation/manager/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Manages authentication state (Google Sign-In + SharedPreferences).
class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this._authRepo, this._prefsService) : super(const AuthInitial());

  final AuthRepo _authRepo;
  final PrefsService _prefsService;

  /// Checks Firebase session and local login flag on app start.
  Future<void> checkAuth() async {
    final user = _authRepo.currentUser;
    final loggedIn = await _prefsService.isLoggedIn();

    if (user != null && loggedIn) {
      emit(Authenticated(user));
    } else {
      emit(const Unauthenticated());
    }
  }

  /// Signs in with Google and persists login status locally.
  Future<void> signInWithGoogle() async {
    emit(const AuthLoading());
    try {
      final user = await _authRepo.signInWithGoogle();
      if (user == null) {
        emit(const Unauthenticated());
        return;
      }
      await _prefsService.setLoggedIn(true);
      emit(Authenticated(user));
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  /// Signs out and clears local login flag.
  Future<void> signOut() async {
    await _authRepo.signOut();
    await _prefsService.clear();
    emit(const Unauthenticated());
  }
}
