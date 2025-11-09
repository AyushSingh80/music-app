//ignore_for_file: avoid_print
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'auth_local_repository.g.dart';

@Riverpod(keepAlive: true)
AuthLocalRepository authLocalRepository(Ref ref) {
  return AuthLocalRepository();
}

class AuthLocalRepository {
  SharedPreferences? _sharedPreferences;

  bool get isInitialized => _sharedPreferences != null;
  Future<void> init() async {
    if (!isInitialized) {
     try {
        _sharedPreferences = await SharedPreferences.getInstance();
      } catch (e) {
        if (kIsWeb) {
          print("Web platform storage initialization error: $e");
          // Provide fallback for web
          _sharedPreferences = await SharedPreferences.getInstance();
        }
        rethrow;
      }
    }
  }

  Future<void> setToken(String? token) async{
     print("🧩 [AuthLocalRepo] setToken() called with: $token");
     if (_sharedPreferences == null) {
      print("❌ [AuthLocalRepo] ERROR: SharedPreferences not initialized!");
      throw Exception("SharedPreferences not initialized");
    }
    if (token != null) {
     await  _sharedPreferences!.setString('auth-token', token);
    }
  }

  String? getToken() {
     if (_sharedPreferences == null) {
      print("⚠️ [AuthLocalRepo] getToken() called before init()");
      return null;
    }
    return _sharedPreferences!.getString('auth-token');
  }
}
