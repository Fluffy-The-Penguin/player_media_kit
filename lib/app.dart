import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'core/router/app_router.dart';

class MagnetPlayerApp extends StatelessWidget {
  const MagnetPlayerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Magnet Player',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      routerConfig: buildRouter(),
    );
  }
}
