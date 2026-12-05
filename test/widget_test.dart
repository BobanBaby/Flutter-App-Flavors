import 'package:app_flavors/main/app_config.dart';
import 'package:app_flavors/main/app_widget.dart';
import 'package:app_flavors/main/flavor.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

void main() {
  group('Flavor', () {
    test('parses valid flavor strings case-insensitively', () {
      expect(Flavor.fromString('dev'), Flavor.dev);
      expect(Flavor.fromString('PROD'), Flavor.prod);
    });

    test('throws ArgumentError for unknown flavor', () {
      expect(() => Flavor.fromString('unknown'), throwsArgumentError);
    });
  });

  group('AppConfig', () {
    test('provides distinct defaults for dev and prod', () {
      final dev = AppConfig.fromFlavor(Flavor.dev);
      final prod = AppConfig.fromFlavor(Flavor.prod);

      expect(dev.isDev, isTrue);
      expect(dev.primaryColor, Colors.red);
      expect(dev.appName, 'App Flavors Dev');

      expect(prod.isProd, isTrue);
      expect(prod.primaryColor, Colors.blue);
      expect(prod.appName, 'App Flavors');
    });
  });

  testWidgets('MyApp renders flavor message and API URL', (tester) async {
    final config = AppConfig.fromFlavor(Flavor.dev);

    await tester.pumpWidget(
      Provider<AppConfig>.value(
        value: config,
        child: const MyApp(),
      ),
    );

    expect(find.text('App Flavors Dev'), findsOneWidget);
    expect(find.text('DEV'), findsOneWidget);
    expect(find.text('This is from Development'), findsOneWidget);
    expect(find.text('API: https://dev.api.example.com'), findsOneWidget);
  });
}
