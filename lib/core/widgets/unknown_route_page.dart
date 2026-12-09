import 'package:flutter/material.dart';

class UnknownRoutePage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Unknown Route')),
      body: const Center(child: Text('Route not found')),
    );
  }
}
