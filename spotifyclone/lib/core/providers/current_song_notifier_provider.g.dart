// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'current_song_notifier_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CurrentSongNotifierProvider)
const currentSongNotifierProviderProvider =
    CurrentSongNotifierProviderProvider._();

final class CurrentSongNotifierProviderProvider
    extends $NotifierProvider<CurrentSongNotifierProvider, SongModel?> {
  const CurrentSongNotifierProviderProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentSongNotifierProviderProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currentSongNotifierProviderHash();

  @$internal
  @override
  CurrentSongNotifierProvider create() => CurrentSongNotifierProvider();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SongModel? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SongModel?>(value),
    );
  }
}

String _$currentSongNotifierProviderHash() =>
    r'da0141bf6313d5bed4ab92588d37d844f806f4ae';

abstract class _$CurrentSongNotifierProvider extends $Notifier<SongModel?> {
  SongModel? build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<SongModel?, SongModel?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<SongModel?, SongModel?>,
              SongModel?,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
