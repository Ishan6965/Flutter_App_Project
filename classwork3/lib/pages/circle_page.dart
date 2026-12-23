import 'package:classwork3/widgets/action_button.dart';
import 'package:classwork3/widgets/input_field.dart';
import 'package:classwork3/widgets/result_card.dart';
import 'package:material_ui/material_ui.dart';

import '../model/circle_model.dart';

class CirclePage extends StatefulWidget {
  const CirclePage({super.key});

  @override
  State<CirclePage> createState() => _CirclePageState();
}

class _CirclePageState extends State<CirclePage> {
  final _radius = TextEditingController();
  String _result = '';

  void _calculate() {
    final r = double.tryParse(_radius.text.trim());
    setState(() {
      if (r == null || !r.isFinite || r < 0) {
        _result = 'Enter a valid radius (0 or more).';
      } else {
        _result = 'Area = ${CircleModel(r).area().toStringAsFixed(2)}';
      }
    });
  }

  @override
  void dispose() {
    _radius.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        InputField(controller: _radius, label: 'Radius'),
        ActionButton(label: 'Calculate area', onPressed: _calculate),
        if (_result.isNotEmpty) ResultCard(text: _result),
      ],
    );
  }
}
