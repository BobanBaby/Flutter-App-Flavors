import 'package:flutter/material.dart';

import 'flavor.dart';

/// Immutable environment configuration for the active [Flavor].
///
/// Values can be overridden at compile time via `--dart-define` or
/// `--dart-define-from-file=config/<flavor>_config.json`.
class AppConfig {
  const AppConfig({
    required this.flavor,
    required this.appName,
    required this.message,
    required this.apiBaseUrl,
    required this.primaryColor,
  });

  final Flavor flavor;
  final String appName;
  final String message;
  final String apiBaseUrl;
  final Color primaryColor;

  bool get isDev => flavor == Flavor.dev;
  bool get isProd => flavor == Flavor.prod;

  /// Builds an [AppConfig] for [flavor], applying any `--dart-define` overrides.
  factory AppConfig.fromFlavor(Flavor flavor) {
    const envAppName = String.fromEnvironment('APP_NAME');
    const envMessage = String.fromEnvironment('MESSAGE');
    const envApiBaseUrl = String.fromEnvironment('API_BASE_URL');

    switch (flavor) {
      case Flavor.dev:
        return AppConfig(
          flavor: Flavor.dev,
          appName: envAppName.isNotEmpty ? envAppName : 'App Flavors Dev',
          message:
              envMessage.isNotEmpty ? envMessage : 'This is from Development',
          apiBaseUrl: envApiBaseUrl.isNotEmpty
              ? envApiBaseUrl
              : 'https://dev.api.example.com',
          primaryColor: Colors.red,
        );
      case Flavor.prod:
        return AppConfig(
          flavor: Flavor.prod,
          appName: envAppName.isNotEmpty ? envAppName : 'App Flavors',
          message:
              envMessage.isNotEmpty ? envMessage : 'This is from Production',
          apiBaseUrl: envApiBaseUrl.isNotEmpty
              ? envApiBaseUrl
              : 'https://api.example.com',
          primaryColor: Colors.blue,
        );
    }
  }
}
