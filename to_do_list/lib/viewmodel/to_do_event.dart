import 'package:equatable/equatable.dart';

import 'todo_state.dart';

sealed class TodoEvent extends Equatable {
  const TodoEvent();

  @override
  List<Object?> get props => [];
}

class TodoAdded extends TodoEvent {
  final String title;
  final String description;

  const TodoAdded({required this.title, this.description = ''});

  @override
  List<Object?> get props => [title, description];
}

class TodoUpdated extends TodoEvent {
  final String id;
  final String title;
  final String description;

  const TodoUpdated({
    required this.id,
    required this.title,
    this.description = '',
  });

  @override
  List<Object?> get props => [id, title, description];
}

class TodoToggled extends TodoEvent {
  final String id;

  const TodoToggled(this.id);

  @override
  List<Object?> get props => [id];
}

class TodoDeleted extends TodoEvent {
  final String id;

  const TodoDeleted(this.id);

  @override
  List<Object?> get props => [id];
}

class TodoDeletionUndone extends TodoEvent {
  const TodoDeletionUndone();
}

class TodoFilterChanged extends TodoEvent {
  final TodoFilter filter;

  const TodoFilterChanged(this.filter);

  @override
  List<Object?> get props => [filter];
}
