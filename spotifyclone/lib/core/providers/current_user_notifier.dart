import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:spotifyclone/core/model/user_model.dart';

part 'current_user_notifier.g.dart';

@Riverpod(keepAlive: true)
class CurrentUserNotifier extends _$CurrentUserNotifier {
  @override
  UserModel? build() {
    return null;
  }

  Future<void> addUser(UserModel user) async {
    state = user;
  }
}
