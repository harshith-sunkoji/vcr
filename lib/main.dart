import 'package:flutter/material.dart';
import 'package:vcr/login.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Virtual Classroom Platform',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: LoginSelectionScreen(),
    );
  }
}