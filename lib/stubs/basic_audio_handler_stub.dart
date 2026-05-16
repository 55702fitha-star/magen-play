// REMOVED: private dependency - stub file
// Original package: https://github.com/namidaco/basic_audio_handler (HTTP 404 - private)
// This file provides stub type definitions so the project compiles without the private package.
// All method bodies are no-ops / return defaults.

import 'dart:async';

import 'package:audio_service/audio_service.dart';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

// ==================== Core Types ====================

abstract class Playable {
  dynamic get key; // REMOVED: private dependency
  T execute<T>({
    required T Function(Selectable item) selectable,
    required T Function(YoutubeID item) youtubeID,
  }); // REMOVED: private dependency

  FutureOr<T> executeAsync<T>({
    required FutureOr<T> Function(Selectable item) selectable,
    required FutureOr<T> Function(YoutubeID item) youtubeID,
  }); // REMOVED: private dependency
}

class Selectable extends Playable {
  final TrackWithDate track;

  Selectable(this.track); // REMOVED: private dependency

  @override
  dynamic get key => track.track.path; // REMOVED: private dependency

  @override
  T execute<T>({
    required T Function(Selectable item) selectable,
    required T Function(YoutubeID item) youtubeID,
  }) => selectable(this); // REMOVED: private dependency

  @override
  FutureOr<T> executeAsync<T>({
    required FutureOr<T> Function(Selectable item) selectable,
    required FutureOr<T> Function(YoutubeID item) youtubeID,
  }) => selectable(this); // REMOVED: private dependency
}

class YoutubeID extends Playable {
  final String id;
  final dynamic playlistID;
  final dynamic queueSource;
  final dynamic sourceNull;
  final dynamic watchNull;
  bool isFavourite;

  YoutubeID({
    required this.id,
    this.playlistID,
    this.queueSource,
    this.sourceNull,
    this.watchNull,
    this.isFavourite = false,
  }); // REMOVED: private dependency

  @override
  dynamic get key => id; // REMOVED: private dependency

  @override
  T execute<T>({
    required T Function(Selectable item) selectable,
    required T Function(YoutubeID item) youtubeID,
  }) => youtubeID(this); // REMOVED: private dependency

  @override
  FutureOr<T> executeAsync<T>({
    required FutureOr<T> Function(Selectable item) selectable,
    required FutureOr<T> Function(YoutubeID item) youtubeID,
  }) => youtubeID(this); // REMOVED: private dependency

  Future<MediaItem> toMediaItem(
    String videoId,
    dynamic videoInfo,
    dynamic videoThumbnail,
    int index,
    int queueLength,
    Duration? duration,
  ) async =>
      MediaItem(id: videoId, title: videoId); // REMOVED: private dependency
}

// ==================== Source Types ====================

abstract class AudioVideoSource {
  const AudioVideoSource(); // REMOVED: private dependency

  factory AudioVideoSource.file(String path) = UriSource; // REMOVED: private dependency
  factory AudioVideoSource.uri(Uri uri, {Map<String, String>? headers}) = UriSource; // REMOVED: private dependency
}

class UriSource extends AudioVideoSource {
  final Uri uri;
  final Map<String, String>? headers;

  UriSource(this.uri, {this.headers}); // REMOVED: private dependency

  factory UriSource.file(String path) => UriSource(Uri.file(path)); // REMOVED: private dependency
  factory UriSource.uri(Uri uri, {Map<String, String>? headers}) => UriSource(uri, headers: headers); // REMOVED: private dependency
}

class HlsSource extends UriSource {
  HlsSource(Uri uri) : super(uri); // REMOVED: private dependency
}

class DashSource extends UriSource {
  DashSource(Uri uri) : super(uri); // REMOVED: private dependency
}

// ==================== Video Source Options ====================

class VideoSourceOptions {
  final UriSource? source;
  final bool loop;
  final bool videoOnly;

  const VideoSourceOptions({
    this.source,
    this.loop = false,
    this.videoOnly = false,
  }); // REMOVED: private dependency
}

// ==================== Player Config ====================

class PlayerConfig {
  final bool skipSilence;
  final bool loudnessEnhancerEnabled;
  final double loudnessEnhancer;
  final bool equalizerEnabled;
  final Map<double, double> equalizer;
  final EqualizerPreset? preset;
  final double volume;
  final double speed;
  final double pitch;
  final bool keepOldVideoSource;

  const PlayerConfig({
    this.skipSilence = false,
    this.loudnessEnhancerEnabled = false,
    this.loudnessEnhancer = 0.0,
    this.equalizerEnabled = false,
    this.equalizer = const {},
    this.preset,
    this.volume = 1.0,
    this.speed = 1.0,
    this.pitch = 1.0,
    this.keepOldVideoSource = true,
  }); // REMOVED: private dependency

  static const initial = PlayerConfig(); // REMOVED: private dependency
  static bool isEqualizerSupported = false; // REMOVED: private dependency
  static bool isLoudnessEnhancerSupported = false; // REMOVED: private dependency

  factory PlayerConfig.fromMap(Map<dynamic, dynamic> map) => const PlayerConfig(); // REMOVED: private dependency

  Map<String, dynamic> toMap() => {}; // REMOVED: private dependency

  PlayerConfig copyWith({
    bool? skipSilence,
    bool? loudnessEnhancerEnabled,
    double? loudnessEnhancer,
    bool? equalizerEnabled,
    Map<double, double>? equalizer,
    EqualizerPreset? preset,
    bool resetPreset = false,
    double? volume,
    double? speed,
    double? pitch,
    bool? keepOldVideoSource,
  }) {
    return PlayerConfig(
      skipSilence: skipSilence ?? this.skipSilence,
      loudnessEnhancerEnabled: loudnessEnhancerEnabled ?? this.loudnessEnhancerEnabled,
      loudnessEnhancer: loudnessEnhancer ?? this.loudnessEnhancer,
      equalizerEnabled: equalizerEnabled ?? this.equalizerEnabled,
      equalizer: equalizer ?? this.equalizer,
      preset: resetPreset ? null : (preset ?? this.preset),
      volume: volume ?? this.volume,
      speed: speed ?? this.speed,
      pitch: pitch ?? this.pitch,
      keepOldVideoSource: keepOldVideoSource ?? this.keepOldVideoSource,
    );
  } // REMOVED: private dependency
}

// ==================== Item Prepare Config ====================

class ItemPrepareConfig<Q, S extends UriSource> {
  final S? source;
  final Q? item;
  final int index;
  final Duration? initialPosition;
  final String? audioTrackId;
  final VideoSourceOptions? videoOptions;
  final bool? itemExists;
  final bool keepOldVideoSource;

  const ItemPrepareConfig(
    this.source, {
    required this.index,
    this.item,
    this.initialPosition,
    this.audioTrackId,
    this.videoOptions,
    this.itemExists,
    this.keepOldVideoSource = true,
  }); // REMOVED: private dependency
}

class ItemPrepareConfigSelectable<Q, S extends UriSource> extends ItemPrepareConfig<Q, S> {
  final CurrentVideoConfig? videoUpdateConfig;

  ItemPrepareConfigSelectable(
    S? source, {
    required int index,
    Q? item,
    Duration? initialPosition,
    String? audioTrackId,
    VideoSourceOptions? videoOptions,
    bool? itemExists,
    this.videoUpdateConfig,
  }) : super(
          source,
          index: index,
          item: item,
          initialPosition: initialPosition,
          audioTrackId: audioTrackId,
          videoOptions: videoOptions,
          itemExists: itemExists,
        ); // REMOVED: private dependency
}

class ItemPreparedPlayerInfo<Q> {
  final ItemPrepareConfig<Q, UriSource>? config;

  const ItemPreparedPlayerInfo({this.config}); // REMOVED: private dependency
}

// ==================== Current Video Config ====================

class CurrentVideoConfig {
  void resetAll() {} // REMOVED: private dependency
  void updateFrom(CurrentVideoConfig? other) {} // REMOVED: private dependency
}

// ==================== Audio Track ====================

class AudioTrack {
  final int groupIndex;
  final int trackIndex;
  final bool isSelected;
  final String? id;
  final String? label;
  final String? language;
  final int? bitrate;
  final int? channelCount;
  final String? mimeType;
  final int? sampleRate;

  const AudioTrack({
    this.groupIndex = 0,
    this.trackIndex = 0,
    this.isSelected = false,
    this.id,
    this.label,
    this.language,
    this.bitrate,
    this.channelCount,
    this.mimeType,
    this.sampleRate,
  }); // REMOVED: private dependency
}

// ==================== Video Info Data ====================

class VideoInfoData {
  final String id;
  final int textureId;
  final int width;
  final int height;
  final int frameRate;
  final int bitrate;
  final int sampleRate;
  final int encoderDelay;
  final int rotationDegrees;
  final String containerMimeType;
  final String label;
  final String language;

  const VideoInfoData({
    this.id = '',
    this.textureId = -1,
    this.width = -1,
    this.height = -1,
    this.frameRate = -1,
    this.bitrate = -1,
    this.sampleRate = -1,
    this.encoderDelay = -1,
    this.rotationDegrees = -1,
    this.containerMimeType = '',
    this.label = '',
    this.language = '',
  }); // REMOVED: private dependency
}

// ==================== Equalizer Types ====================

class AndroidEqualizerExtended {
  Future<bool> setEnabled(bool enabled) async => false; // REMOVED: private dependency
  Future<AndroidEqualizerParameters> get parameters async => AndroidEqualizerParameters(); // REMOVED: private dependency
  Stream<AndroidEqualizerParameters> get parametersStream => Stream.empty(); // REMOVED: private dependency
  Future<EqualizerPreset?> setPreset(EqualizerPreset? preset, Map<double, double> currentEq) async => null; // REMOVED: private dependency
}

class AndroidEqualizerParameters {
  final List<AndroidEqualizerBand> bands;
  final double minDecibels;
  final double maxDecibels;

  const AndroidEqualizerParameters({
    this.bands = const [],
    this.minDecibels = -15.0,
    this.maxDecibels = 15.0,
  }); // REMOVED: private dependency
}

class AndroidEqualizerBand {
  final double centerFrequency;

  const AndroidEqualizerBand({this.centerFrequency = 0}); // REMOVED: private dependency

  Future<void> setGain(double gain) async {} // REMOVED: private dependency
}

class EqualizerPreset {
  final String name;

  const EqualizerPreset({this.name = ''}); // REMOVED: private dependency
}

// ==================== Loudness Enhancer ====================

class AndroidLoudnessEnhancerExtended {
  static const double kMinGain = -15.0; // REMOVED: private dependency
  static const double kMaxGain = 15.0; // REMOVED: private dependency

  final Rx<double> targetGainTrack = 0.0.obs;

  Future<void> setTargetGainTrack(double gain) async {} // REMOVED: private dependency
  Future<void> setTargetGainUser(double gain) async {} // REMOVED: private dependency
  void setEnabledUser(bool enabled) {} // REMOVED: private dependency
  double getActualGainFromUser(bool enabled, double targetGainUser) => 0.0; // REMOVED: private dependency
}

// ==================== Interruption Types ====================

enum InterruptionAction {
  pause,
  continuePlayback,
  duck,
  doNothing,
} // REMOVED: private dependency

enum InterruptionType {
  becomingNoisy,
  pause,
} // REMOVED: private dependency

// ==================== Audio Load Configuration ====================

class AudioLoadConfiguration {
  final AndroidLoadControl? androidLoadControl;

  const AudioLoadConfiguration({this.androidLoadControl}); // REMOVED: private dependency
}

class AndroidLoadControl {
  final Duration minBufferDuration;
  final Duration maxBufferDuration;
  final Duration bufferForPlaybackAfterRebufferDuration;
  final bool prioritizeTimeOverSizeThresholds;

  const AndroidLoadControl({
    this.minBufferDuration = const Duration(seconds: 5),
    this.maxBufferDuration = const Duration(minutes: 3),
    this.bufferForPlaybackAfterRebufferDuration = const Duration(seconds: 5),
    this.prioritizeTimeOverSizeThresholds = true,
  }); // REMOVED: private dependency
}

// ==================== Sleep Timer ====================

class SleepTimerConfig {
  final bool enableSleepAfterItems;
  final bool enableSleepAfterMins;
  final int sleepAfterMin;
  final int sleepAfterItems;

  const SleepTimerConfig({
    this.enableSleepAfterItems = false,
    this.enableSleepAfterMins = false,
    this.sleepAfterMin = 0,
    this.sleepAfterItems = 0,
  }); // REMOVED: private dependency
}

// ==================== Playback State ====================

class PlaybackStateWrapper {
  final bool playing;
  final Duration position;
  final Duration bufferedPosition;
  final Duration updatePosition;

  const PlaybackStateWrapper({
    this.playing = false,
    this.position = Duration.zero,
    this.bufferedPosition = Duration.zero,
    this.updatePosition = Duration.zero,
  }); // REMOVED: private dependency
}

// ==================== AVPlayer ====================

abstract class AVPlayer {
  Stream<PlaybackEvent> get playbackEventStream;
  Stream<List<AudioTrack>?> get audioTracksStream;
  Stream<VideoInfoData> get videoInfoStream;
  Stream<Duration> get bufferedPositionStream;
  Stream<ProcessingState> get processingStateStream;
  Stream<Duration> get positionStream;
  Stream<Duration?> get durationStream;
  Stream<double> get volumeStream;
  Stream<double> get speedStream;
  Stream<double> get pitchStream;
  Stream<bool> get playingStream;

  int? get androidAudioSessionId;
  ProcessingState get processingState;
  Duration get bufferedPosition;
  Duration get position;
  Duration? get duration;
  double get volume;
  double get speed;
  double get pitch;
  bool get playing;
  UriSource? get audioSource;
  bool get isDisposed;
  bool get hasVideoOptions;

  Future<Duration?> setSource<T>(ItemPrepareConfig<T, UriSource> config);
  Future<void> setVideo(VideoSourceOptions? video);
  Future<void> play();
  Future<void> pause();
  Future<void> seek(Duration? position);
  Future<void> stop();
  Future<void> freePlayer();
  Future<void> dispose();
  Future<void> setSkipSilenceEnabled(bool enabled);
  Future<void> setVolume(double volume);
  Future<void> setPitch(double pitch);
  Future<void> setSpeed(double speed);
  Future<void> setAudioTrack(String? trackId);
  Future<bool> addMediaNext<T>(ItemPrepareConfig<T, UriSource> config);
  Future<void> removeAllMediaNext();
} // REMOVED: private dependency

// ==================== BasicAudioHandler ====================

typedef YoutubeIDToMediaItemCallback = Future<MediaItem> Function(int index, int queueLength); // REMOVED: private dependency

abstract class BasicAudioHandler<Q extends Playable> {
  final currentItem = Rxn<Q>();
  final currentQueue = Rx<List<Q>>([]);
  final currentIndex = 0.obs;
  final currentPositionMS = 0.obs;
  final isPlaying = false.obs;
  final playWhenReady = false.obs;
  final currentState = Rxn<ProcessingState>();
  final numberOfRepeats = 0.obs;
  final latestInsertedIndex = (-1).obs;
  final isModifyingQueue = false.obs;
  final buffered = Duration.zero.obs;
  final mediaItem = Rxn<MediaItem>();
  final playbackState = Rxn<PlaybackState>();
  final audioTracks = Rxn<List<AudioTrack>?>();
  final videoPlayerInfo = Rxn<VideoInfoData?>();
  final sleepTimerConfig = SleepTimerConfig().obs;
  final replayGainLinearVolumeMultiplierRx = 1.0.obs;
  final userPlayerVolumeForItem = 1.0.obs;
  final currentSpeed = 1.0.obs;

  AndroidEqualizerExtended? get equalizerExtended => null; // REMOVED: private dependency
  AndroidLoudnessEnhancerExtended? get loudnessEnhancerExtended => null; // REMOVED: private dependency
  int? get androidSessionId => null; // REMOVED: private dependency

  void Function(dynamic e, StackTrace? st)? onVideoError; // REMOVED: private dependency

  AudioLoadConfiguration? get defaultAndroidLoadConfig => null; // REMOVED: private dependency

  InterruptionAction defaultOnInterruption(InterruptionType type) => InterruptionAction.pause; // REMOVED: private dependency

  Future<Map<String, int>> prepareTotalListenTime() async => {}; // REMOVED: private dependency

  FutureOr<ItemPrepareConfig<Q, UriSource>?> prepareItem(Q item, int index) => null; // REMOVED: private dependency

  Future<void> onItemPlay(Q item, int index, Function skipItem, ItemPreparedPlayerInfo<Q>? preparedItemInfo) async {} // REMOVED: private dependency

  void onIndexChanged(int newIndex, Q newItem) {} // REMOVED: private dependency

  Future<void> onQueueChanged() async {} // REMOVED: private dependency

  Future<void> onReorderItems(int currentIndex, Q itemDragged) async {} // REMOVED: private dependency

  FutureOr<void> beforeQueueAddOrInsert(Iterable<Q> items) {} // REMOVED: private dependency

  Future<void> clearQueue() async {} // REMOVED: private dependency

  Future<void>? beforeSkippingToItem() => null; // REMOVED: private dependency

  Future<void> assignNewQueue<Id>({
    required int playAtIndex,
    required Iterable<Q> queue,
    bool shuffle = false,
    bool startPlaying = true,
    int? maximumItems,
    void Function()? onQueueEmpty,
    void Function()? onIndexAndQueueSame,
    void Function(List<Q> finalizedQueue)? onQueueDifferent,
    void Function(Q currentItem)? onAssigningCurrentItem,
    bool Function(Q? currentItem, Q itemToPlay)? canRestructureQueueOnly,
    void Function()? onRestructuringQueue,
    Id Function(Q currentItem)? duplicateRemover,
  }) async {} // REMOVED: private dependency

  FutureOr<void> ensureReplayGainVolumeUpdated(Playable? item, {dynamic streamsResult}) {} // REMOVED: private dependency

  FutureOr<PlayerConfig?> getPlayerConfigForItem(Playable? item, AVPlayer player) => null; // REMOVED: private dependency

  FutureOr<int> itemToDurationInSeconds(Q item) => 0; // REMOVED: private dependency

  String? itemToTotalListenTimeKey(Q? item) => null; // REMOVED: private dependency

  FutureOr<void> onItemMarkedListened(Q item, int listenedSeconds, double listenedPercentage) {} // REMOVED: private dependency

  void setPlayWhenReady(bool value) {} // REMOVED: private dependency

  Future<void> play() async {} // REMOVED: private dependency
  Future<void> pause() async {} // REMOVED: private dependency
  Future<void> seek(Duration position) async {} // REMOVED: private dependency
  void onPlayRaw({bool attemptFixVolume = true}) {} // REMOVED: private dependency
  void onPauseRaw() {} // REMOVED: private dependency
  void togglePlayPause() {} // REMOVED: private dependency
  Future<void> skipToNext() async {} // REMOVED: private dependency
  Future<void> skipToPrevious() async {} // REMOVED: private dependency
  Future<void> skipToQueueItem(int index) async {} // REMOVED: private dependency
  Future<void> onDispose() async {} // REMOVED: private dependency

  Future<void> addToQueue(Iterable<Q> items, {bool insertNext = false, bool insertAfterLatest = false}) async {} // REMOVED: private dependency
  Future<void> insertInQueue(Iterable<Q> items, int index) async {} // REMOVED: private dependency
  Future<bool> moveToNext(int index) async => false; // REMOVED: private dependency
  Future<bool> moveToAfterLatestInserted(int index) async => false; // REMOVED: private dependency
  Future<bool> moveToLast(int index) async => false; // REMOVED: private dependency
  Future<void> removeFromQueue(int index) async {} // REMOVED: private dependency
  Future<void> replaceAllItemsInQueue(Playable oldItem, Playable newItem) async {} // REMOVED: private dependency
  Future<void> replaceAllItemsInQueueBulk(Map<Playable, Playable> oldNewMap) async {} // REMOVED: private dependency
  Future<void> replaceWhereInQueue(bool Function(Q) test, Q Function(Q) replace) async {} // REMOVED: private dependency
  int removeRangeFromQueue(int start, int end) => 0; // REMOVED: private dependency
  int removeAllPrevious() => 0; // REMOVED: private dependency
  int removeAllNext() => 0; // REMOVED: private dependency
  int removeAllExceptCurrent() => 0; // REMOVED: private dependency

  void reorderItems(int oldIndex, int newIndex) {} // REMOVED: private dependency
  Future<void> shuffleAllItems(dynamic Function(Q) keyGetter) async {} // REMOVED: private dependency
  Future<void> shuffleNextItems() async {} // REMOVED: private dependency
  int removeDuplicatesFromQueue(dynamic Function(Q) keyGetter) => 0; // REMOVED: private dependency

  void updateNumberOfRepeats(int newNumber) {} // REMOVED: private dependency
  void updateSleepTimerValues({bool? enableSleepAfterItems, bool? enableSleepAfterMins, int? sleepAfterMin, int? sleepAfterItems}) {} // REMOVED: private dependency
  void resetSleepTimer() {} // REMOVED: private dependency

  Future<void> setVolumeWithMultiplier(double volume) async {} // REMOVED: private dependency
  Future<void> setPlayerPitch(double pitch) async {} // REMOVED: private dependency
  Future<void> setPlayerSpeed(double speed) async {} // REMOVED: private dependency
  Future<void> setSkipSilenceEnabled(bool enabled) async {} // REMOVED: private dependency

  void invokeQueueModifyLock() {} // REMOVED: private dependency
  void invokeQueueModifyLockRelease({bool isCanceled = false}) {} // REMOVED: private dependency

  void refreshRxVariables() {} // REMOVED: private dependency

  void onVolumeChangeAddListener(String key, void Function(double) fn) {} // REMOVED: private dependency
  void onVolumeChangeRemoveListener(String key) {} // REMOVED: private dependency

  Rx<Map<String, int>>? get totalListenedTimeInSec => null; // REMOVED: private dependency

  void startCounterToAListen(Q item) {} // REMOVED: private dependency

  Future<void> setVideo(VideoSourceOptions? video) async {} // REMOVED: private dependency
  Future<void> setAudioOnlyPlayback(bool audioOnly) async {} // REMOVED: private dependency
  Future<void> resetGaplessPlaybackData() async {} // REMOVED: private dependency
  void beginEarlyCrossFadeOutIfRequired() {} // REMOVED: private dependency

  Future<void> tryAddingMixPlaylist(String videoId) async {} // REMOVED: private dependency
  Future<void> tryGenerateWaveform(YoutubeID? video) async {} // REMOVED: private dependency

  Future<Duration?> setSource(
    UriSource source, {
    required int index,
    Q? item,
    VideoSourceOptions? videoOptions,
    Duration? initialPosition,
    String? audioTrackId,
    Duration? Function(Duration duration)? initialPositionFallback,
    bool isVideoFile = false,
  }) async => null; // REMOVED: private dependency

  Future<void> setAudioTrack(String? trackId) async {} // REMOVED: private dependency
  Future<void> setVideoSource({required AudioVideoSource source, bool loopingAnimation = false, bool isFile = false, bool videoOnly = false}) async {} // REMOVED: private dependency

  PlaybackState transformEvent(PlaybackEvent event, bool isFavourite, int itemIndex) => PlaybackState(); // REMOVED: private dependency

  void onNotificationFavouriteButtonPressed(Q item) {} // REMOVED: private dependency

  void refreshCurrentItemPlayerConfig() {} // REMOVED: private dependency

  static AVPlayer createPlayer({
    bool disableVideo = true,
    AVPlayer Function()? exoplayerCreator,
    AVPlayer Function()? exoplayerSWCreator,
  }) =>
      _StubAVPlayer(); // REMOVED: private dependency

  AVPlayer createPlayerInstance() => _StubAVPlayer(); // REMOVED: private dependency

  bool get isLastItem => true; // REMOVED: private dependency
}

class _StubAVPlayer implements AVPlayer {
  @override
  Stream<PlaybackEvent> get playbackEventStream => Stream.empty();
  @override
  Stream<List<AudioTrack>?> get audioTracksStream => Stream.empty();
  @override
  Stream<VideoInfoData> get videoInfoStream => Stream.empty();
  @override
  Stream<Duration> get bufferedPositionStream => Stream.empty();
  @override
  Stream<ProcessingState> get processingStateStream => Stream.empty();
  @override
  Stream<Duration> get positionStream => Stream.empty();
  @override
  Stream<Duration?> get durationStream => Stream.empty();
  @override
  Stream<double> get volumeStream => Stream.empty();
  @override
  Stream<double> get speedStream => Stream.empty();
  @override
  Stream<double> get pitchStream => Stream.empty();
  @override
  Stream<bool> get playingStream => Stream.empty();
  @override
  int? get androidAudioSessionId => null;
  @override
  ProcessingState get processingState => ProcessingState.idle;
  @override
  Duration get bufferedPosition => Duration.zero;
  @override
  Duration get position => Duration.zero;
  @override
  Duration? get duration => null;
  @override
  double get volume => 1.0;
  @override
  double get speed => 1.0;
  @override
  double get pitch => 1.0;
  @override
  bool get playing => false;
  @override
  UriSource? get audioSource => null;
  @override
  bool get isDisposed => false;
  @override
  bool get hasVideoOptions => false;
  @override
  Future<Duration?> setSource<T>(ItemPrepareConfig<T, UriSource> config) async => null;
  @override
  Future<void> setVideo(VideoSourceOptions? video) async {}
  @override
  Future<void> play() async {}
  @override
  Future<void> pause() async {}
  @override
  Future<void> seek(Duration? position) async {}
  @override
  Future<void> stop() async {}
  @override
  Future<void> freePlayer() async {}
  @override
  Future<void> dispose() async {}
  @override
  Future<void> setSkipSilenceEnabled(bool enabled) async {}
  @override
  Future<void> setVolume(double volume) async {}
  @override
  Future<void> setPitch(double pitch) async {}
  @override
  Future<void> setSpeed(double speed) async {}
  @override
  Future<void> setAudioTrack(String? trackId) async {}
  @override
  Future<bool> addMediaNext<T>(ItemPrepareConfig<T, UriSource> config) async => false;
  @override
  Future<void> removeAllMediaNext() async {}
}

// ==================== Widget Stubs ====================

class PlayableTitleSubtitleWidget extends StatelessWidget {
  final bool isYTID;
  final Widget Function(String? title, String? artist) builder;

  const PlayableTitleSubtitleWidget({
    super.key,
    required this.isYTID,
    required this.builder,
  }); // REMOVED: private dependency

  @override
  Widget build(BuildContext context) => builder(null, null);
}

// ==================== Rx stub helpers ====================

// Minimal Rx types that match the project's GetX-style patterns
// These are likely already provided by other packages in the project,
// but we reference them here for type compatibility.

class Rxn<T> {
  T? value;
  Rxn([T? v]) : value = v;
  T? get valueR => value;
  void addListener(void Function() fn) {}
  void removeListener(void Function() fn) {}
}

class Rx<T> {
  T value;
  Rx(this.value);
  T get valueR => value;
}

extension ObsExt on num {
  Rx<double> get obs => Rx<double>(toDouble());
}

extension ObsBoolExt on bool {
  Rx<bool> get obs => Rx<bool>(this);
}

extension RxnExt<T> on T {
  Rxn<T> get obso => Rxn<T>(this);
}
