import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'feature/add_logs/presentation/add_logs_screen.dart';
import 'feature/todays_log/presentation/log_screen.dart';

void main() async {
  await Hive.initFlutter('hive_boxes');

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: 'home',
      routes: {
        'home': (context) => LogScreen(),
        'add_log': (context) => AddLogsScreen(),
      },
    );
  }
}
