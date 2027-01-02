import 'package:equatable/equatable.dart';
import 'package:to_do_list/pages/todo_model.dart';

enum TodoFilter { all, pending, completed }

class TodoState extends Equatable {
  final List<Todo> todos;
  final TodoFilter filter;
  final Todo? lastDeleted;
  final int? lastDeletedIndex;

  const TodoState({
    this.todos = const [],
    this.filter = TodoFilter.all,
    this.lastDeleted,
    this.lastDeletedIndex,
  });

  List<Todo> get filteredTodos => switch (filter) {
    TodoFilter.all => todos,
    TodoFilter.pending => todos.where((t) => !t.isCompleted).toList(),
    TodoFilter.completed => todos.where((t) => t.isCompleted).toList(),
  };

  int get pendingCount => todos.where((t) => !t.isCompleted).length;

  TodoState copyWith({
    List<Todo>? todos,
    TodoFilter? filter,
    Todo? lastDeleted,
    int? lastDeletedIndex,
    bool clearLastDeleted = false,
  }) {
    return TodoState(
      todos: todos ?? this.todos,
      filter: filter ?? this.filter,
      lastDeleted: clearLastDeleted ? null : lastDeleted ?? this.lastDeleted,
      lastDeletedIndex: clearLastDeleted
          ? null
          : lastDeletedIndex ?? this.lastDeletedIndex,
    );
  }

  @override
  List<Object?> get props => [todos, filter, lastDeleted, lastDeletedIndex];
}
