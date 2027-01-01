import 'package:kisansetu_project/widgets/buyer_searchbar.dart';
import 'package:kisansetu_project/widgets/stat_card.dart';
import 'package:material_ui/material_ui.dart';

class BuyerPage extends StatefulWidget {
  const BuyerPage({super.key});

  @override
  State<BuyerPage> createState() => _BuyerPageState();
}

class _BuyerPageState extends State<BuyerPage> {
  bool _showProducts = false;

  @override
  Widget build(BuildContext context) {
    const heading = TextStyle(fontSize: 18, fontWeight: FontWeight.bold);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: const Text('KisanSetu')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Hello Buyer', style: TextStyle(fontSize: 20)),
              const SizedBox(height: 16),
              const Center(
                child: Text('Find fresh crops', style: TextStyle(fontSize: 20)),
              ),
              const SizedBox(height: 16),
              const BuyerSearchBar(),
              const SizedBox(height: 24),
              const Text('Browse Categories', style: TextStyle(fontSize: 18)),
              const SizedBox(height: 12),
              const CategoryList(),
              const SizedBox(height: 32),
              const Text('Your Activity', style: heading),
              const SizedBox(height: 24),
              const Row(
                children: [
                  StatCard(title: 'Pending\nOrders: 0'),
                  SizedBox(width: 20),
                  StatCard(title: 'Active\nOrders: 0'),
                ],
              ),
              const SizedBox(height: 40),
              Row(
                children: [
                  const Expanded(
                    child: Text('AVAILABLE PRODUCTS', style: heading),
                  ),
                  ElevatedButton(
                    onPressed: () {},
                    child: const Text('See All'),
                  ),
                ],
              ),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    setState(() => _showProducts = !_showProducts);
                  },
                  child: Text(_showProducts ? 'Hide' : 'Unhide'),
                ),
              ),
              if (_showProducts) const Text('No products yet'),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        child: Center(
          child: TextButton(onPressed: () {}, child: const Text('Home')),
        ),
      ),
    );
  }
}
