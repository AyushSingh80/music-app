// ignore_for_file: avoid_print

import 'dart:convert';

import 'package:fpdart/fpdart.dart';
import 'package:http/http.dart' as http;
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:spotifyclone/core/constants/server_constants.dart';
import 'package:spotifyclone/core/failure/failure.dart';
import 'package:spotifyclone/core/model/user_model.dart';

part 'auth_remote_repositories.g.dart';

@riverpod
AuthRemoteRepositories authRemoteRepositories(Ref ref) {
  return AuthRemoteRepositories();
}

class AuthRemoteRepositories {
  final String url = ServerConstants.serverUrl;
  Future<Either<Failure, UserModel>> signup({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final response = await http.post(
        Uri.parse("$url/api/auth/signup"),
        headers: {'Content-type': 'application/json'},
        body: jsonEncode({"name": name, "email": email, "password": password}),
      );
      final resBody = jsonDecode(response.body) as Map<String, dynamic>;
      if (response.statusCode != 201) {
        return Left(Failure(message: resBody.toString()));
      }
      return Right(UserModel.fromMap(resBody));
    } catch (e) {
      print(e);
      return Left(Failure(message: e.toString()));
    }
  }

  Future<Either<Failure, UserModel>> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await http.post(
        Uri.parse("$url/api/auth/login"),
        headers: {'Content-type': 'application/json'},
        body: jsonEncode({"email": email, "password": password}),
      );
      final resBody = jsonDecode(response.body) as Map<String, dynamic>;
      if (response.statusCode != 200) {
        return Left(Failure(message: resBody['detail']));
      }
      return Right(
        UserModel.fromMap(resBody['user']).copyWith(token: resBody['token']),
      );
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }

  Future<Either<Failure, UserModel>> getCurrentUserData(String token) async {
    print("get current user data");
    try {
      final response = await http.get(
        Uri.parse("$url/api/auth/"),
        headers: {'Content-type': 'application/json', 'auth-token': token},
      );
      final resBody = jsonDecode(response.body) as Map<String, dynamic>;
      if (response.statusCode != 200) {
        return Left(Failure(message: resBody['detail']));
      }
      return Right(UserModel.fromMap(resBody).copyWith(token: token));
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }
}
