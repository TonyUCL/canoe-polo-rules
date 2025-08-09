import 'package:flutter/material.dart';
import 'core/router.dart';
import 'core/theme.dart';

class CanoePoloApp extends StatelessWidget {
  const CanoePoloApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Canoe Polo Rules',
      debugShowCheckedModeBanner: false,
      routerConfig: appRouter,
      theme: buildTheme(),
    );
  }
}
