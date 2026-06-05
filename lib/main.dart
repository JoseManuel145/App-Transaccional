// main.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:movil_transaccional/app.dart';
import 'package:movil_transaccional/core/inyection_container.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => authViewModel),
      ],
      child: const MyApp(),
    ),
  );
}