// REMOVED: private dependency - stub file
// Original package: https://github.com/namidaco/namico_subscription_manager (HTTP 404 - private)
// This file provides stub type definitions so the project compiles without the private package.
// All method bodies are no-ops / return defaults.

import 'dart:async';

import 'package:namida/stubs/namico_login_manager_stub.dart';

enum MembershipType {
  unknown,
  none,
  cutie,
  pookie,
  patootie,
  owner,
}

class SupabaseSub {
  final String? name;
  final DateTime? availableTill;
  final String? uuid;
  final String? email;

  const SupabaseSub({this.name, this.availableTill, this.uuid, this.email});

  MembershipType toMembershipType() => MembershipType.unknown; // REMOVED: private dependency
}

class SupportTier {
  final String? userName;
  final String? imageUrl;
  final double? ammountUSD;

  const SupportTier({this.userName, this.imageUrl, this.ammountUSD});

  MembershipType toMembershipType() => MembershipType.unknown; // REMOVED: private dependency
}

class SupabaseSubCacheInfo {
  final String? uuid;
  final String? email;
  const SupabaseSubCacheInfo({this.uuid, this.email});
}

// REMOVED: private dependency - stub implementations below

class _PatreonManager {
  Future<SupportTier?> getUserSupportTierInCacheValid() async => null;
  Future<SupportTier?> getUserSupportTier({
    required Completer<String?>? redirectUrlCompleter,
    required LoginPageConfiguration pageConfig,
    required SignInDecision signIn,
  }) async => null;
  Future<SupportTier?> getUserSupportTierWithoutLogin() async => null;
}

class _SupabaseManager {
  Future<SupabaseSub?> getUserSubValidCache() async => null;
  Future<SupabaseSubCacheInfo?> getUserSubInCache() async => null;
  Future<SupabaseSub> fetchUserValid({
    required String uuid,
    required String email,
    required String deviceId,
  }) async => const SupabaseSub();
  Future<SupabaseSub> claimSubscription({
    required String uuid,
    required String email,
    required String deviceId,
  }) async => const SupabaseSub();
}

class _CacheManager {
  void deletePatreonCache() {}
}

class NamicoSubscriptionManager {
  static void initialize({required String dataDirectory}) {} // REMOVED: private dependency
  static void Function(String message, Object? e, StackTrace? st)? onError; // REMOVED: private dependency
  static final patreon = _PatreonManager(); // REMOVED: private dependency
  static final supabase = _SupabaseManager(); // REMOVED: private dependency
  static final cacheManager = _CacheManager(); // REMOVED: private dependency
}
