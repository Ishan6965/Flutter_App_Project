import 'package:material_ui/material_ui.dart';

class BuyerSearchBar extends StatelessWidget {
  const BuyerSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        hintText: 'Search here...',
        filled: true,
        fillColor: Colors.brown.shade50,
        border: InputBorder.none,
      ),
    );
  }
}

class CategoryList extends StatelessWidget {
  const CategoryList({super.key});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      children: [
        ActionChip(label: const Text('Vegetables'), onPressed: () {}),
        ActionChip(label: const Text('Fruits'), onPressed: () {}),
      ],
    );
  }
}
