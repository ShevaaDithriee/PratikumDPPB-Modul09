import 'package:flutter/material.dart';
import 'package:pertemuan8/hello_world.dart';
import 'package:pertemuan8/column_widget.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Aplikasi Flutter Pertama',
      home: ColumnWidget(), // pastikan class ini ada di column_widget.dart
    );
  }
}
