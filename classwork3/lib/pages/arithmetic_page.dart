import 'package:classwork3/widgets/action_button.dart';
import 'package:classwork3/widgets/input_field.dart';
import 'package:classwork3/widgets/result_card.dart';
import 'package:material_ui/material_ui.dart';

import '../model/arithmetic_model.dart';

class ArithmeticPage extends StatefulWidget {
  const ArithmeticPage({super.key});

  @override
  State<ArithmeticPage> createState() => _ArithmeticPageState();
}

class _ArithmeticPageState extends State<ArithmeticPage> {
  final _first = TextEditingController();
  final _second = TextEditingController();
  String _result = '';

  void _calculate(String op) {
    final a = double.tryParse(_first.text.trim());
    final b = double.tryParse(_second.text.trim());
    setState(() {
      if (a == null || b == null || !a.isFinite || !b.isFinite) {
        _result = 'Enter two valid numbers.';
        return;
      }
      final model = ArithmeticModel(a, b);
      final double? value = switch (op) {
        '+' => model.add(),
        '-' => model.subtract(),
        '×' => model.multiply(),
        _ => model.divide(),
      };
      _result = value == null ? 'Cannot divide by zero.' : 'Result = $value';
    });
  }

  @override
  void dispose() {
    _first.dispose();
    _second.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        InputField(controller: _first, label: 'First number'),
        InputField(controller: _second, label: 'Second number'),
        Wrap(
          spacing: 8,
          children: [
            for (final op in ['+', '-', '×', '÷'])
              ActionButton(label: op, onPressed: () => _calculate(op)),
          ],
        ),
        if (_result.isNotEmpty) ResultCard(text: _result),
      ],
    );
  }
}
