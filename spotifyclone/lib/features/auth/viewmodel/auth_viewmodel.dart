//ignore_for_file: avoid_print
import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:spotifyclone/core/providers/current_user_notifier.dart';
import 'package:spotifyclone/core/model/user_model.dart';
import 'package:spotifyclone/features/auth/repositories/auth_local_repository.dart';
import 'package:spotifyclone/features/auth/repositories/auth_remote_repositories.dart';
part 'auth_viewmodel.g.dart';

@Riverpod(keepAlive: true)
class AuthViewModel extends _$AuthViewModel {
  AuthRemoteRepositories get _authRemoteRepository =>
      // ignore: only_use_keep_alive_inside_keep_alive
      ref.watch(authRemoteRepositoriesProvider);
  AuthLocalRepository get _authLocalRepository =>
      ref.watch(authLocalRepositoryProvider);
  CurrentUserNotifier get _currentUserNotifier =>
      ref.watch(currentUserProvider.notifier);
  @override
  AsyncValue<UserModel>? build() {
    return null;
  }

  Future<void> initSharedPreferences() async {
    print("authVM initShared Called");
    await _authLocalRepository.init();
    print("authVM initShared done");
  }

  Future<void> signUpUser({
    required String name,
    required String email,
    required String password,
  }) async {
    state = AsyncValue.loading();
    final res = await _authRemoteRepository.signup(
      name: name,
      email: email,
      password: password,
    );
    final val = switch (res) {
      Left(value: final l) => state = AsyncValue.error(
        l.message,
        StackTrace.current,
      ),
      Right(value: final r) => state = AsyncValue.data(r),
    };
    if (val.hasValue) {
      state = val;
      state = null;
    }
  }

  Future<void> loginUser({
    required String email,
    required String password,
  }) async {
    print("🔐 [AuthViewModel] login() called");
    state = AsyncValue.loading();
    final res = await _authRemoteRepository.login(
      email: email,
      password: password,
    );
    if (!ref.mounted) return;
    print("🔍 [AuthVM] ref.mounted = ${ref.mounted}");
    final val = switch (res) {
      Left(value: final l) => state = AsyncValue.error(
        l.message,
        StackTrace.current,
      ),
      Right(value: final r) => _loginSuccess(r),
    };
  }

  Future<AsyncValue<UserModel>?> _loginSuccess(UserModel user) async {
    print("🏁 [AuthViewModel] _loginSuccess() with token: ${user.token}");

    await _authLocalRepository.setToken(user.token);
    await _currentUserNotifier.addUser(user);
    print("✅ [AuthViewModel] Token stored successfully");
    return state = AsyncValue.data(user);
  }

  // Future<UserModel?> getData() async {
// In your AuthViewModel
Future<UserModel?> getData() async {
  state = AsyncValue.loading();
  print("Get Data called with init $_authLocalRepository");
  final token = _authLocalRepository.getToken();
  print(token);

  if (token != null) {
    print("Get Data called with init for getCurrentUserData $_authLocalRepository");
    final res = await _authRemoteRepository.getCurrentUserData(token);
    
    // Check for mounted *after* the await
    if (!ref.mounted) return null;

    final val = switch (res) {
      Left(value: final l) => state = AsyncValue.error(
          l.message,
          StackTrace.current,
        ),
      Right(value: final r) => _getDataSuccess(r),
    };
    return val.value;
  }

  // 🚀 THE FIX: If token is null, stop loading and set state to data(null)
  state =  null;
  return null;
}

  AsyncValue<UserModel> _getDataSuccess(UserModel user)  {
     _currentUserNotifier.addUser(user);
    return state = AsyncValue.data(user);
  }
}
