import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app_config.dart';
import 'app_widget.dart';
import 'flavor.dart';

void mainCommon(Flavor flavor) {
  WidgetsFlutterBinding.ensureInitialized();
  final config = AppConfig.fromFlavor(flavor);

  runApp(
    Provider<AppConfig>.value(
      value: config,
      child: const MyApp(),
    ),
  );
}
