import 'package:material_ui/material_ui.dart';

import 'screens/home_screen.dart';

void main() => runApp(const AgriCarnetApp());

class AgriCarnetApp extends StatelessWidget {
  const AgriCarnetApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AgriCarnet Market',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
      ),
      home: const HomeScreen(),
    );
  }
}