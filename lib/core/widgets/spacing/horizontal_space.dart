import 'package:flutter/material.dart';

class HorizontalSpace extends StatelessWidget {
  const new({super.key, required this.width});
  final double width;

  @override
  Widget build(BuildContext context) {
    return SizedBox(width: width);
  }
}
