import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:to_do_list/pages/todo_model.dart';
import 'package:to_do_list/viewmodel/to_do_event.dart';
import 'package:to_do_list/viewmodel/todo_viewmodel.dart';

/// Opens the form. Pass a todo to edit it, or nothing to add a new one.
void showTodoForm(BuildContext context, {Todo? todo}) {
  final bloc = context.read<TodoBloc>();
  showDialog(
    context: context,
    builder: (_) => TodoFormDialog(bloc: bloc, todo: todo),
  );
}

// StatefulWidget is used only to manage the text controllers, not todo data.
class TodoFormDialog extends StatefulWidget {
  final TodoBloc bloc;
  final Todo? todo;

  const TodoFormDialog({super.key, required this.bloc, this.todo});

  @override
  State<TodoFormDialog> createState() => _TodoFormDialogState();
}

class _TodoFormDialogState extends State<TodoFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final _title = TextEditingController(text: widget.todo?.title);
  late final _description = TextEditingController(
    text: widget.todo?.description,
  );

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    final todo = widget.todo;
    widget.bloc.add(
      todo == null
          ? TodoAdded(title: _title.text, description: _description.text)
          : TodoUpdated(
              id: todo.id,
              title: _title.text,
              description: _description.text,
            ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.todo == null ? 'Add Todo' : 'Edit Todo'),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _title,
              autofocus: true,
              decoration: const InputDecoration(labelText: 'Title'),
              validator: (value) => value == null || value.trim().isEmpty
                  ? 'Title is required'
                  : null,
            ),
            TextFormField(
              controller: _description,
              decoration: const InputDecoration(
                labelText: 'Description (optional)',
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(onPressed: _save, child: const Text('Save')),
      ],
    );
  }
}
