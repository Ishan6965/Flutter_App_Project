import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:to_do_list/viewmodel/to_do_event.dart';
import 'package:to_do_list/viewmodel/todo_state.dart';
import 'package:to_do_list/viewmodel/todo_viewmodel.dart';

class FilterBar extends StatelessWidget {
  const FilterBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: BlocBuilder<TodoBloc, TodoState>(
        builder: (context, state) => SegmentedButton<TodoFilter>(
          segments: const [
            ButtonSegment(value: TodoFilter.all, label: Text('All')),
            ButtonSegment(value: TodoFilter.pending, label: Text('Pending')),
            ButtonSegment(
              value: TodoFilter.completed,
              label: Text('Completed'),
            ),
          ],
          selected: {state.filter},
          showSelectedIcon: false,
          onSelectionChanged: (selection) =>
              context.read<TodoBloc>().add(TodoFilterChanged(selection.first)),
        ),
      ),
    );
  }
}
