import 'package:material_ui/material_ui.dart';

import '../models/models.dart';

class MarketScreen extends StatelessWidget {
  const MarketScreen({super.key});

  static const listings = [
    Listing('Cassava', 'Amina Ngo', 'Mbalmayo', 120, 250),
    Listing('Plantain', 'Paul Essomba', 'Obala', 80, 300),
    Listing('Tomato', 'Grace Tabi', 'Bafia', 60, 400),
    Listing('Groundnut', 'Jean Mvondo', 'Mbankomo', 45, 600),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Market')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: listings.length,
        itemBuilder: (context, index) {
          final l = listings[index];

          return Card(
            child: ListTile(
              leading: const CircleAvatar(child: Icon(Icons.storefront)),
              title: Text('${l.crop} - ${l.quantityKg} kg'),
              subtitle: Text('${l.farmer}, ${l.village}'),
              trailing: Text('${l.priceXafPerKg} XAF/kg'),
            ),
          );
        },
      ),
    );
  }
}
