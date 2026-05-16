// REMOVED: private dependency - stub file
// Original package: https://github.com/namidaco/namico_login_manager (HTTP 404 - private)
// This file provides stub type definitions so the project compiles without the private package.
// All method bodies are no-ops / return defaults.

import 'package:flutter/material.dart';

class LoginPageConfiguration {
  final Widget header;
  final void Function(dynamic) popPage;
  final void Function(Widget page, bool opaque) pushPage;

  const LoginPageConfiguration({
    required this.header,
    required this.popPage,
    required this.pushPage,
  }); // REMOVED: private dependency
}

enum YoutiLoginProgress {
  canceled,
  failed,
}

enum AccountCookiesValidity {
  valid,
  invalid,
  unknown,
}

typedef YoutiLoginProgressCallback = void Function(YoutiLoginProgress, [AccountCookiesValidity?]); // REMOVED: private dependency

enum SignInDecision {
  forceSignIn,
}
