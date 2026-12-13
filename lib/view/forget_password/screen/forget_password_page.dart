import 'package:animoo/core/resources/padding_manager.dart';
import 'package:flutter/material.dart';

import '../widgets/forget_password_app_bar.dart';

class ForgetPasswordPage extends StatelessWidget {
  const ForgetPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ForgetPasswordAppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsetsGeometry.symmetric(
              horizontal: PaddingManager.pw18,
            ),
          ),
        ),
      ),
    );
  }
}
