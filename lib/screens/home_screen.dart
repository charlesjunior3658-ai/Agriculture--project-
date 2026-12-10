import 'package:material_ui/material_ui.dart';

import '../models/models.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const crops = [
    Crop('Maize', 'Field A', 'Growing', 45000),
    Crop('Cassava', 'Field B', 'Ready to harvest', 80000),
    Crop('Tomato', 'Field C', 'Needs watering', 30000),
  ];

  static const listings = [
    Listing('Cassava', 'Amina Ngo', 'Mbalmayo', 120, 250),
    Listing('Tomato', 'Paul Essomba', 'Obala', 60, 400),
    Listing('Maize', 'Grace Tabi', 'Bafia', 200, 180),
  ];

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('AgriCarnet Market')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const _SummaryCard(),
          const SizedBox(height: 16),
          Text('My crops', style: textTheme.titleLarge),
          for (final c in crops)
            Card(
              child: ListTile(
                leading: const CircleAvatar(child: Icon(Icons.eco)),
                title: Text(c.name),
                subtitle: Text('${c.field} - ${c.status}'),
                trailing: Text('${c.profitXaf} XAF'),
              ),
            ),
          const SizedBox(height: 16),
          Text('Market listings', style: textTheme.titleLarge),
          for (final l in listings)
            Card(
              child: ListTile(
                leading: const CircleAvatar(child: Icon(Icons.storefront)),
                title: Text('${l.crop} - ${l.quantityKg} kg'),
                subtitle: Text('${l.farmer}, ${l.village}'),
                trailing: Text('${l.priceXafPerKg} XAF/kg'),
              ),
            ),
        ],
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard();

  @override
  Widget build(BuildContext context) {
    return const Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _Stat('Expenses', '85 000 XAF'),
            _Stat('Sales', '240 000 XAF'),
            _Stat('Profit', '155 000 XAF'),
          ],
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(label),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }
}