import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:to_do_list/pages/widgets/filter_bar.dart';
import 'package:to_do_list/pages/widgets/show_todo_form.dart';
import 'package:to_do_list/pages/widgets/todo_tile.dart';
import 'package:to_do_list/viewmodel/to_do_event.dart';
import 'package:to_do_list/viewmodel/todo_state.dart';
import 'package:to_do_list/viewmodel/todo_viewmodel.dart';

class TodoPage extends StatelessWidget {
  const TodoPage({super.key});

  @override
  Widget build(BuildContext context) {
    // BlocListener handles one-time actions, such as showing a SnackBar.
    return BlocListener<TodoBloc, TodoState>(
      listenWhen: (previous, current) =>
          current.lastDeleted != null &&
          previous.lastDeleted != current.lastDeleted,
      listener: (context, state) {
        final bloc = context.read<TodoBloc>();
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text('Deleted "${state.lastDeleted!.title}"'),
              action: SnackBarAction(
                label: 'Undo',
                onPressed: () => bloc.add(const TodoDeletionUndone()),
              ),
            ),
          );
      },
      child: Scaffold(
        appBar: AppBar(
          // BlocBuilder rebuilds the UI when the state changes.
          title: BlocBuilder<TodoBloc, TodoState>(
            builder: (context, state) =>
                Text('Todo List (${state.pendingCount} pending)'),
          ),
        ),
        body: Column(
          children: [
            const FilterBar(),
            Expanded(
              child: BlocBuilder<TodoBloc, TodoState>(
                builder: (context, state) {
                  final todos = state.filteredTodos;
                  if (todos.isEmpty) {
                    return const Center(child: Text('No todos to show.'));
                  }
                  return ListView.builder(
                    itemCount: todos.length,
                    itemBuilder: (context, index) => TodoTile(
                      key: ValueKey(todos[index].id),
                      todo: todos[index],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () => showTodoForm(context),
          tooltip: 'Add todo',
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}
