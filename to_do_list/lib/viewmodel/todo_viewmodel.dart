import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:to_do_list/model/todo_model.dart';
import 'package:to_do_list/viewmodel/to_do_event.dart';
import 'package:to_do_list/viewmodel/todo_state.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  int _nextId = 0;

  TodoBloc() : super(const TodoState()) {
    on<TodoAdded>(_onAdded);
    on<TodoUpdated>(_onUpdated);
    on<TodoToggled>(_onToggled);
    on<TodoDeleted>(_onDeleted);
    on<TodoDeletionUndone>(_onDeletionUndone);
    on<TodoFilterChanged>(
      (event, emit) => emit(state.copyWith(filter: event.filter)),
    );
  }

  void _onAdded(TodoAdded event, Emitter<TodoState> emit) {
    final title = event.title.trim();
    if (title.isEmpty) return;

    final todo = Todo(
      id: '${_nextId++}',
      title: title,
      description: event.description.trim(),
    );
    // A new list is created so that the old state is never changed.
    emit(state.copyWith(todos: [...state.todos, todo]));
  }

  void _onUpdated(TodoUpdated event, Emitter<TodoState> emit) {
    final title = event.title.trim();
    if (title.isEmpty) return;

    emit(
      state.copyWith(
        todos: state.todos
            .map(
              (t) => t.id == event.id
                  ? t.copyWith(
                      title: title,
                      description: event.description.trim(),
                    )
                  : t,
            )
            .toList(),
      ),
    );
  }

  void _onToggled(TodoToggled event, Emitter<TodoState> emit) {
    emit(
      state.copyWith(
        todos: state.todos
            .map(
              (t) => t.id == event.id
                  ? t.copyWith(isCompleted: !t.isCompleted)
                  : t,
            )
            .toList(),
      ),
    );
  }

  void _onDeleted(TodoDeleted event, Emitter<TodoState> emit) {
    final index = state.todos.indexWhere((t) => t.id == event.id);
    if (index == -1) return;

    final todos = [...state.todos];
    final removed = todos.removeAt(index);
    emit(
      state.copyWith(
        todos: todos,
        lastDeleted: removed,
        lastDeletedIndex: index,
      ),
    );
  }

  void _onDeletionUndone(TodoDeletionUndone event, Emitter<TodoState> emit) {
    final todo = state.lastDeleted;
    final index = state.lastDeletedIndex;
    if (todo == null || index == null) return;

    final todos = [...state.todos]
      ..insert(index.clamp(0, state.todos.length), todo);
    emit(state.copyWith(todos: todos, clearLastDeleted: true));
  }
}
