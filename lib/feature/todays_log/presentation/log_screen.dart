import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../../core/model/log_model.dart';

class LogScreen extends StatefulWidget {
  const LogScreen({super.key});

  @override
  State<LogScreen> createState() => _LogScreenState();
}

class _LogScreenState extends State<LogScreen> {
  Box? boxContainer;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Todays Logs')),
      body: SafeArea(child: _taskBody()),
      floatingActionButton: FloatingActionButton.small(
        backgroundColor: Colors.green.shade400,
        onPressed: () {
          Navigator.of(context).pushNamed('add_log');
        },
        child: Icon(Icons.add, color: Colors.amberAccent.shade200),
      ),
    );
  }

  Widget _taskBody() {
    return FutureBuilder(
      future: Hive.openBox('logs'),
      builder: (BuildContext context, AsyncSnapshot snapshot) {
        if (snapshot.connectionState == ConnectionState.done) {
          boxContainer = snapshot.data;
          return _showlogs();
        } else {
          return const Center(child: CircularProgressIndicator());
        }
      },
    );
  }

  Widget _showlogs() {
    return ValueListenableBuilder(
      valueListenable: Hive.box('logs').listenable(),
      builder: (context, value, child) {
        List taskContainerList = boxContainer!.values.toList();
        return ListView.builder(
          itemCount: taskContainerList.length,
          itemBuilder: (context, index) {
            final storedTask = taskContainerList[index];
            if (storedTask is! Map) {
              throw FormatException(
                'Expected a map for log entry at index $index.',
              );
            }
            var task = LogModel.fromJson(Map<String, dynamic>.from(storedTask));
            return ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 8,
              ),
              title: Text(
                task.title,
                style: TextStyle(
                  decoration: task.done ? TextDecoration.lineThrough : null,
                  color: Colors.black,
                  fontSize: 18,
                ),
              ),
              subtitle: Text(task.timestamp.toString()),
              trailing: Icon(
                task.done
                    ? Icons.check_box_outlined
                    : Icons.check_box_outline_blank_outlined,
                color: Colors.green.shade700,
              ),
              onTap: () {
                task = task.copyWith(done: !task.done);
                boxContainer!.putAt(index, task.toMap());
              },
            );
          },
        );
      },
    );
  }
}
