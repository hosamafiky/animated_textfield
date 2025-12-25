import 'package:flutter/material.dart';

import 'widgets/app_textfield.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(
        body: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: .center,
              children: [
                AppTextfield(hintText: 'Email'),
                SizedBox(height: 20),
                AppTextfield(hintText: 'Password', obscureText: true),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
