import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
// import 'package:spotifyclone/core/providers/current_song_notifier_provider.dart';
import 'package:spotifyclone/core/providers/current_user_notifier.dart';
import 'package:spotifyclone/core/utils.dart';
import 'package:spotifyclone/features/home/model/fav_song_model.dart';
import 'package:spotifyclone/features/home/model/song_model.dart';
import 'package:spotifyclone/features/home/repositories/home_local_repository.dart';
import 'package:spotifyclone/features/home/repositories/home_repository.dart';

part 'home_viewmodel.g.dart';

@riverpod
Future<List<SongModel>> getAllSongs(Ref ref) async {
  final token = ref.watch(currentUserProvider.select((user) => user!.token));
  final res = await ref.watch(homeRepositoryProvider).getAllSongs(token: token);
  return switch (res) {
    Left(value: final l) => throw l.message,
    Right(value: final r) => r,
  };
}

@riverpod
Future<List<SongModel>> getFavSongs(Ref ref) async {
  final token = ref.watch(currentUserProvider.select((user) => user!.token));
  final res = await ref.watch(homeRepositoryProvider).getFavSongs(token: token);
  return switch (res) {
    Left(value: final l) => throw l.message,
    Right(value: final r) => r,
  };
}

@riverpod
class HomeViewmodel extends _$HomeViewmodel {
  HomeRepository get _homeRepository => ref.read(homeRepositoryProvider);
  HomeLocalRepository get _homeLocalRepository =>
      ref.read(homeLocalRepositoryProvider);

  @override
  AsyncValue? build() {
    return null;
  }

  Future<void> uploadSong({
    required File selectedAudio,
    required File selectedThumbnail,
    required String songName,
    required String artist,
    required Color selectedColor,
  }) async {
    state = AsyncValue.loading();
    final res = await _homeRepository.uploadSong(
      selectedAudio: selectedAudio,
      selectedThumbnail: selectedThumbnail,
      songName: songName,
      artist: artist,
      hex: rgbToHex(selectedColor),
      token: ref.read(currentUserProvider)!.token,
    );
    final val = switch (res) {
      Left(value: final l) => state = AsyncValue.error(
        l.message,
        StackTrace.current,
      ),
      Right(value: final r) => state = AsyncValue.data(r),
    };
    debugPrint(val.toString());
  }

  List<SongModel> getRecentlyPlayedSongs() {
    return _homeLocalRepository.loadSongs();
  }

  Future<void> favSong({required String songId}) async {
    state = AsyncValue.loading();
    final res = await _homeRepository.favSong(
      songId: songId,
      token: ref.read(currentUserProvider)!.token,
    );
    // debugPrint(res.toString());
    final val = switch (res) {
      Left(value: final l) => state = AsyncValue.error(
        l.message,
        StackTrace.current,
      ),
      Right(value: final r) => _favSongSuccess(r, songId),
    };
    debugPrint(val.toString());
  }

  AsyncValue _favSongSuccess(bool isFavourited, String songId) {
    final userNotifier = ref.read(currentUserProvider.notifier);
    if (isFavourited) {
      userNotifier.addUser(
        ref
            .read(currentUserProvider)!
            .copyWith(
              favorites: [
                ...ref.read(currentUserProvider)!.favorites,
                FavSongModel(id: '', song_id: songId, user_id: ''),
              ],
            ),
      );
    } else {
      userNotifier.addUser(
        ref
            .read(currentUserProvider)!
            .copyWith(
              favorites: ref
                  .read(currentUserProvider)!
                  .favorites
                  .where((fav) => fav.song_id != songId)
                  .toList(),
            ),
      );
    }
    ref.invalidate(getFavSongsProvider);
    return state = AsyncValue.data(isFavourited);
  }
}
