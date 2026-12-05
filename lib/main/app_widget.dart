import 'package:app_flavors/main/app_config.dart';
import 'package:app_flavors/ui/home.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final config = Provider.of<AppConfig>(context);

    return MaterialApp(
      title: config.appName,
      debugShowCheckedModeBanner: config.isDev,
      theme: ThemeData(
        colorSchemeSeed: config.primaryColor,
        useMaterial3: true,
      ),
      home: Home(config: config),
    );
  }
}
