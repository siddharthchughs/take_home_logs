import 'package:flutter/material.dart';

enum SingingCharacter { orderPlaced, followUp, orderDelivered, orderCancelled }

extension SingingCharacterLabel on SingingCharacter {
  String get label => switch (this) {
    SingingCharacter.orderPlaced => 'Order Placed',
    SingingCharacter.followUp => 'Follow-Up',
    SingingCharacter.orderDelivered => 'Order Delivered',
    SingingCharacter.orderCancelled => 'Order Cancelled',
  };
}

class OutCome extends StatefulWidget {
  const OutCome({super.key, required this.onOutcomeSelected});
  final ValueChanged<SingingCharacter> onOutcomeSelected;

  @override
  State<OutCome> createState() => _OutComeState();
}

class _OutComeState extends State<OutCome> {
  SingingCharacter? _character = SingingCharacter.orderPlaced;

  void _onOutcomeChanged(SingingCharacter? value) {
    if (value == null) {
      return;
    }

    setState(() {
      _character = value;
    });
    widget.onOutcomeSelected(value);
  }

  @override
  Widget build(BuildContext context) {
    return RadioGroup<SingingCharacter>(
      groupValue: _character,
      onChanged: _onOutcomeChanged,
      child: const Column(
        children: <Widget>[
          RadioListTile<SingingCharacter>(
            title: Text('Order Placed'),
            value: SingingCharacter.orderPlaced,
          ),
          RadioListTile<SingingCharacter>(
            title: Text('Follow-Up'),
            value: SingingCharacter.followUp,
          ),
          RadioListTile<SingingCharacter>(
            title: Text('Order Delivered'),
            value: SingingCharacter.orderDelivered,
          ),
          RadioListTile<SingingCharacter>(
            title: Text('Order Cancelled'),
            value: SingingCharacter.orderCancelled,
          ),
        ],
      ),
    );
  }
}
