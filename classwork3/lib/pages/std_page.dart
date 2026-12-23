import 'package:classwork3/model/student_model.dart';
import 'package:classwork3/widgets/action_button.dart';
import 'package:classwork3/widgets/input_field.dart';
import 'package:classwork3/widgets/result_card.dart';
import 'package:material_ui/material_ui.dart';

class StudentPage extends StatefulWidget {
  const StudentPage({super.key});

  @override
  State<StudentPage> createState() => _StudentPageState();
}

class _StudentPageState extends State<StudentPage> {
  final _name = TextEditingController();
  final _roll = TextEditingController();
  final _course = TextEditingController();
  final _address = TextEditingController();
  StudentModel? _student;

  void _save() {
    final values = [
      _name,
      _roll,
      _course,
      _address,
    ].map((c) => c.text.trim()).toList();

    if (values.any((v) => v.isEmpty)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in all fields.')),
      );
      return;
    }

    setState(() {
      _student = StudentModel(
        name: values[0],
        rollNo: values[1],
        course: values[2],
        address: values[3],
      );
    });
  }

  @override
  void dispose() {
    for (final c in [_name, _roll, _course, _address]) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = _student;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        InputField(controller: _name, label: 'Name', isNumber: false),
        InputField(controller: _roll, label: 'Roll number', isNumber: false),
        InputField(controller: _course, label: 'Course', isNumber: false),
        InputField(controller: _address, label: 'Address', isNumber: false),
        ActionButton(label: 'Show details', onPressed: _save),
        if (s != null)
          ResultCard(
            text:
                'Name: ${s.name}\nRoll number: ${s.rollNo}\n'
                'Course: ${s.course}\nAddress: ${s.address}',
          ),
      ],
    );
  }
}
