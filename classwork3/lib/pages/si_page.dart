import 'package:material_ui/material_ui.dart';

import '../model/interest_model.dart';
import '../widget/action_button.dart';
import '../widget/input_field.dart';
import '../widget/result_card.dart';

class SiPage extends StatefulWidget {
  const SiPage({super.key});

  @override
  State<SiPage> createState() => _SiPageState();
}

class _SiPageState extends State<SiPage> {
  final _principal = TextEditingController();
  final _rate = TextEditingController();
  final _time = TextEditingController();
  String _result = '';

  bool _isValid(double? v) => v != null && v.isFinite && v >= 0;

  void _calculate() {
    final p = double.tryParse(_principal.text.trim());
    final r = double.tryParse(_rate.text.trim());
    final t = double.tryParse(_time.text.trim());
    setState(() {
      if (!_isValid(p) || !_isValid(r) || !_isValid(t)) {
        _result = 'Enter valid values (0 or more).';
        return;
      }
      final model = InterestModel(p!, r!, t!);
      _result =
          'Simple Interest = ${model.simpleInterest().toStringAsFixed(2)}\n'
          'Total Amount = ${model.totalAmount().toStringAsFixed(2)}';
    });
  }

  @override
  void dispose() {
    _principal.dispose();
    _rate.dispose();
    _time.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        InputField(controller: _principal, label: 'Principal'),
        InputField(controller: _rate, label: 'Rate (% per year)'),
        InputField(controller: _time, label: 'Time (years)'),
        ActionButton(label: 'Calculate interest', onPressed: _calculate),
        if (_result.isNotEmpty) ResultCard(text: _result),
      ],
    );
  }
}
