import 'package:animoo/core/resources/colors_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../core/resources/routes_manager.dart';

class AnimooApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(375, 812),
      splitScreenMode: true,
      minTextAdapt: true,
      builder: (_, child) {
        return MaterialApp(
          theme: ThemeData().copyWith(
            scaffoldBackgroundColor: ColorsManager.kWhiteColor,
          ),
          debugShowCheckedModeBanner: false,
          title: 'Animoo',
          onGenerateRoute: RoutesManager.onGenerateRoute,
          initialRoute: RoutesName.loginPage,
        );
      },
    );
  }
}
