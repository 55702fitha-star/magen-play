// REMOVED: private dependency - stub file
// Original package: https://github.com/MSOB7YY/flutter_sharing_intent (HTTP 404 - private)
// This file provides stub type definitions so the project compiles without the private package.
// All method bodies are no-ops / return defaults.

import 'dart:async';

class SharedMediaFile {
  final String value;
  final String? realPath;

  const SharedMediaFile({required this.value, this.realPath}); // REMOVED: private dependency
}

class FlutterSharingIntent {
  static final FlutterSharingIntent instance = FlutterSharingIntent._();

  FlutterSharingIntent._(); // REMOVED: private dependency

  Future<List<SharedMediaFile>> getInitialSharing() async => []; // REMOVED: private dependency

  Stream<List<SharedMediaFile>> getMediaStream() => Stream.value([]); // REMOVED: private dependency
}
