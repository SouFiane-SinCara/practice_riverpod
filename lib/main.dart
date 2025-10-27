import 'package:flutter/material.dart';
import 'package:practice_riverpod/core/di/di.dart';
import 'package:practice_riverpod/features/home/presentation/UI/home_page.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  setup();

  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: HomePage());
  }
}
