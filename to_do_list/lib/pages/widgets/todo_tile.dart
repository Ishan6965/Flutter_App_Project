import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:to_do_list/model/todo_model.dart';
import 'package:to_do_list/pages/widgets/show_todo_form.dart';
import 'package:to_do_list/viewmodel/to_do_event.dart';
import 'package:to_do_list/viewmodel/todo_viewmodel.dart';

class TodoTile extends StatelessWidget {
  final Todo todo;

  const TodoTile({super.key, required this.todo});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<TodoBloc>();

    return ListTile(
      leading: Checkbox(
        value: todo.isCompleted,
        onChanged: (_) => bloc.add(TodoToggled(todo.id)),
      ),
      title: Text(
        todo.title,
        style: TextStyle(
          decoration: todo.isCompleted ? TextDecoration.lineThrough : null,
        ),
      ),
      subtitle: todo.description.isEmpty ? null : Text(todo.description),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: const Icon(Icons.edit),
            tooltip: 'Edit',
            onPressed: () => showTodoForm(context, todo: todo),
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            tooltip: 'Delete',
            onPressed: () => bloc.add(TodoDeleted(todo.id)),
          ),
        ],
      ),
    );
  }
}
