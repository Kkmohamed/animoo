import 'package:animoo/core/resources/routes_manager.dart';
import 'package:flutter/material.dart';

class AnimooApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Animoo',
      onGenerateRoute: RoutesManager.onGenerateRoute,
      initialRoute: RoutesName.loginPage,
    );
  }
}
