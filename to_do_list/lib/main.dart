import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:to_do_list/pages/todo_page.dart';
import 'package:to_do_list/viewmodel/todo_viewmodel.dart';

void main() => runApp(const TodoApp());

class TodoApp extends StatelessWidget {
  const TodoApp({super.key});

  @override
  Widget build(BuildContext context) {
    // BlocProvider creates the Bloc once and shares it with all widgets below.
    return BlocProvider(
      create: (_) => TodoBloc(),
      child: MaterialApp(
        title: 'Todo List',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: Colors.indigo),
        home: const TodoPage(),
      ),
    );
  }
}
