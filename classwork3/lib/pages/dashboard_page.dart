import 'package:classwork3/pages/std_page.dart';
import 'package:material_ui/material_ui.dart';

import 'arithmetic_page.dart';
import 'circle_page.dart';
import 'si_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _index = 0;

  final List<String> _titles = const [
    'Area of Circle',
    'Arithmetic',
    'Simple Interest',
    'Student Details',
  ];

  final List<Widget> _pages = const [
    CirclePage(),
    ArithmeticPage(),
    SiPage(),
    StudentPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_titles[_index])),
      // IndexedStack keeps each page's input when switching tabs.
      body: IndexedStack(index: _index, children: _pages),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.circle_outlined),
            label: 'Circle',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.calculate), label: 'Arith'),
          BottomNavigationBarItem(icon: Icon(Icons.percent), label: 'SI'),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Std Details',
          ),
        ],
      ),
    );
  }
}
