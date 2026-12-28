import 'package:flutter/material.dart';

import 'src/shell.dart';
import 'src/theme.dart';

void main() {
  runApp(const StarbookApp());
}

class StarbookApp extends StatelessWidget {
  const StarbookApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'StarBook',
      debugShowCheckedModeBanner: false,
      theme: buildStarbookTheme(),
      home: const AppShell(),
    );
  }
}
