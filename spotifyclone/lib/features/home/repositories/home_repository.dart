import 'dart:convert';
import 'dart:io';

import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:spotifyclone/core/constants/server_constants.dart';
import 'package:spotifyclone/core/failure/failure.dart';
import 'package:http/http.dart' as http;
import 'package:spotifyclone/features/home/model/song_model.dart';
part 'home_repository.g.dart';

@riverpod
HomeRepository homeRepository(Ref ref) {
  return HomeRepository();
}

class HomeRepository {
  Future<Either<Failure, String>> uploadSong({
    required File selectedAudio,
    required File selectedThumbnail,
    required String songName,
    required String artist,
    required String hex,
    required String token,
  }) async {
    try {
      final request = http.MultipartRequest(
        'POST',
        Uri.parse('${ServerConstants.serverUrl}/song/upload'),
      );

      request
        ..files.addAll([
          await http.MultipartFile.fromPath('song', selectedAudio.path),
          await http.MultipartFile.fromPath(
            'thumbnail',
            selectedThumbnail.path,
          ),
        ])
        ..fields.addAll({
          'artist': artist,
          'song_name': songName,
          'hex_code': hex,
        })
        ..headers.addAll({'auth-token': token});
      final res = await request.send();
      if (res.statusCode != 201) {
        return Left(Failure(message: await res.stream.bytesToString()));
      }
      return Right(await res.stream.bytesToString());
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }

  Future<Either<Failure, List<SongModel>>> getAllSongs({
    required String token,
  }) async {
    try {
      final res = await http.get(
        Uri.parse('${ServerConstants.serverUrl}/song/list'),
        headers: {'Content-Type': 'application/json', 'auth-token': token},
      );
      var resBodyMap = jsonDecode(res.body);
      if (res.statusCode != 200) {
        resBodyMap = resBodyMap as Map<String, dynamic>;
        return Left(Failure(message: resBodyMap['detail']));
      }
      resBodyMap = resBodyMap as List;
      List<SongModel> songs = [];
      for (final map in resBodyMap) {
        songs.add(SongModel.fromMap(map));
      }
      return Right(songs);
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }

  Future<Either<Failure, bool>> favSong({
    required String token,
    required String songId,
  }) async {
    try {
      final res = await http.post(
        Uri.parse('${ServerConstants.serverUrl}/song/favorite'),
        headers: {'Content-Type': 'application/json', 'auth-token': token},
        body: jsonEncode({"song_id": songId}),
      );
      print(res.statusCode);
      var resBodyMap = jsonDecode(res.body);
      print("resBodyMap ${resBodyMap}");
      if (res.statusCode != 200) {
        resBodyMap = resBodyMap as Map<String, dynamic>;
        return Left(Failure(message: resBodyMap['detail']));
      }

      return Right(resBodyMap['message']);
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }

  Future<Either<Failure, List<SongModel>>> getFavSongs({
    required String token,
  }) async {
    try {
      final res = await http.get(
        Uri.parse('${ServerConstants.serverUrl}/song/list/favorites'),
        headers: {'Content-Type': 'application/json', 'auth-token': token},
      );
      var resBodyMap = jsonDecode(res.body);
      if (res.statusCode != 200) {
        resBodyMap = resBodyMap as Map<String, dynamic>;
        return Left(Failure(message: resBodyMap['detail']));
      }
      resBodyMap = resBodyMap as List;
      List<SongModel> songs = [];
      for (final map in resBodyMap) {
        songs.add(SongModel.fromMap(map['song']));
      }
      return Right(songs);
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }
}
