import 'package:material_ui/material_ui.dart';

class InputField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final bool isNumber;

  const InputField({
    super.key,
    required this.controller,
    required this.label,
    this.isNumber = true,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        keyboardType: isNumber
            ? const TextInputType.numberWithOptions(decimal: true, signed: true)
            : TextInputType.text,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }
}
