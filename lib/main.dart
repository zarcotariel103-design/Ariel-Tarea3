import 'package:flutter/material.dart';
import 'pantalla_principal.dart';

void main() {
  runApp(MyApp());
}

class MiApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplicación Flutter',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.lightBlue[50],
      ),
      home: MyApp(),
    );
  }
}
