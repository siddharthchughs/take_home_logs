import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

import '../../../core/model/log_model.dart';
import '../../widget/outcome_item.dart';

class AddLogsScreen extends StatefulWidget {
  AddLogsScreen({super.key});

  @override
  State<StatefulWidget> createState() => _AddLogsScreenState();
}

class _AddLogsScreenState extends State<AddLogsScreen> {
  late double _deviceWidth, _deviceHeight;
  final form_key = GlobalKey<FormState>();
  String? shopName;
  String? outcome = SingingCharacter.orderPlaced.label;
  String? note;
  Box? box;

  void submit() {
    final isValidated = form_key.currentState!.validate();
    print('Form validated: $isValidated');
    if (!isValidated) {
      return;
    }

    if (isValidated) {
      form_key.currentState!.save();
      print('Shop Name: $shopName');
      print('Outcome: $outcome');
      print('Note: $note');
      var task = LogModel(
        title: shopName!,
        outcome: outcome ?? '',
        timestamp: DateTime.now(),
        note: note ?? '',
        done: false,
      );
      box!.add(task.toMap());
      setState(() {
        shopName = null;
        outcome = '';
        note = null;
      });
    }
    Navigator.pop(context);
  }

  void clearTextInput() {
    print('Clearing text input');
    setState(() {
      shopName = null;
      note = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        backgroundColor: Colors.blueAccent.shade400,
        title: const Text(
          'Add Shop Log',
          style: TextStyle(
            fontSize: 20,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
        ),
      ),
      body: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          _addTaskHeader(),
          const SizedBox(height: 12),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8.0),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 4.0,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: 16.0,
              vertical: 8.0,
            ),
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 8.0),
              child: FutureBuilder(
                future: Hive.openBox('logs'),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.done) {
                    box = snapshot.data;
                    return _addLogForm();
                  } else {
                    return const Center(child: CircularProgressIndicator());
                  }
                },
              ),
            ),
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  Widget _addTaskHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 12),
          _headerText('Log a shop visit'),
          const SizedBox(height: 12),
          _subHeaderText(
            'Saved on your device, you can view them in the logs screen.',
          ),
        ],
      ),
    );
  }

  Widget _addLogForm() {
    return Form(
      key: form_key,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextFormField(
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter a shop name';
              }
              return null;
            },
            onSaved: (value) {
              setState(() {
                shopName = value!;
              });
            },
            keyboardType: TextInputType.text,
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(labelText: 'Shop name'),
          ),
          const SizedBox(height: 20),
          const Text(
            'Outcome',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            textAlign: TextAlign.start,
          ),
          const SizedBox(height: 8),
          OutCome(
            onOutcomeSelected: (updatedOutcome) {
              outcome = updatedOutcome.label;
            },
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 150,
            child: TextFormField(
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your note for the shop visit';
                }
                return null;
              },
              onSaved: (value) {
                setState(() {
                  note = value!;
                });
              },
              textInputAction: TextInputAction.go,
              keyboardType: TextInputType.text,
              maxLines: 10,
              decoration: const InputDecoration(labelText: 'Log Note'),
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            flex: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                TextButton.icon(
                  label: const Text(
                    'Reset',
                    style: TextStyle(fontSize: 18, color: Colors.blueAccent),
                  ),
                  icon: const Icon(Icons.refresh, color: Colors.blueAccent),
                  onPressed: () {
                    clearTextInput();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 12,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                ElevatedButton(
                  onPressed: submit,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent.shade400,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25.0),
                    ),
                  ),
                  child: const Text(
                    'Save Log',
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _headerText(String text) {
    return const Text(
      'Log a shop visit',
      style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
    );
  }

  Widget _subHeaderText(String text) {
    return const Text(
      'Saved on your device, you can view them in the logs screen.',
      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
    );
  }
}
