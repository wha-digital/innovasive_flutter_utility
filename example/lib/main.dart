import 'package:flutter/material.dart';
import 'package:innovasive_flutter_utility/innovasive_flutter_utility.dart';

void main() async {
  await InnovasiveFlutterUtility.initial();

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: KeepAliveWrapper(
        child: Scaffold(
          body: Center(
            child: ToButton(
              onPressed: () {
                SystemLocale.set('en');
              },
              child: Text(DateFormat('d MMM y').format(DateTime.now())),
            ),
          ),
        ),
      ),
    );
  }
}
