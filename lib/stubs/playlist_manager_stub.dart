// REMOVED: private dependency - stub file
// Original package: https://github.com/namidaco/playlist_manager (HTTP 404 - private)
// This file provides stub type definitions so the project compiles without the private package.
// All method bodies are no-ops / return defaults.

import 'dart:async';

import 'package:flutter/material.dart';

// ==================== module/playlist_id.dart ====================

class PlaylistID {
  final String id;

  const PlaylistID({required this.id}); // REMOVED: private dependency

  factory PlaylistID.fromJson(dynamic json) => PlaylistID(id: json?['id'] ?? ''); // REMOVED: private dependency

  Map<String, dynamic> toJson() => {'id': id}; // REMOVED: private dependency

  @override
  bool operator ==(Object other) => other is PlaylistID && id == other.id;

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() => 'PlaylistID($id)';
}

// ==================== class/favourite_playlist.dart ====================

class FavouritePlaylist<T, E, S> {
  final Map<T, bool> map;
  final T Function(E item) trackToKey;

  FavouritePlaylist({required this.map, required this.trackToKey}); // REMOVED: private dependency

  bool isFavourite(E item) => map[trackToKey(item)] ?? false; // REMOVED: private dependency

  void toggleFavourite(E item) {
    final key = trackToKey(item);
    map[key] = !(map[key] ?? false);
  } // REMOVED: private dependency
}

// ==================== core/enum.dart ====================

enum PlaylistType {
  defaultType,
  history,
  mostPlayed,
  favourites,
} // REMOVED: private dependency

// ==================== playlist_manager.dart ====================

// The main playlist_manager barrel export.
// Stubs for any top-level exports go here.

class PlaylistManager {
  static void initialize() {} // REMOVED: private dependency
}
