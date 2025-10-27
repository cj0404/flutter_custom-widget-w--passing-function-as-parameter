/*Research Activity:
    Custom widgets - are charts with user-defined connectors, data sources, monitoring elements, instances, widget properties, filters, background image, and chart properties.
    Passing functions as parameters - it is useful in dynamically changing the behaviour of the function.
*/

import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final List<String> fruits = [
    'Apple',
    'Orange',
    'Pineapple',
    'Star Apple',
    'Banana',
    'Strawberry',
  ];

  void onFruitTap(BuildContext context, String fruit) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('You tapped on $fruit!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text("Fruit List")),
        body: ListView.builder(
          itemCount: fruits.length,
          itemBuilder: (context, index) {
            final fruit = fruits[index];
            return FruitCard(
              fruitName: fruit,
              index: index,
              onTap: (name) => onFruitTap(context, name),
            );
          },
        ),
      ),
    );
  }
}

class FruitCard extends StatelessWidget {
  final String fruitName;
  final int index;
  final Function(String) onTap;

  const FruitCard({
    super.key,
    required this.fruitName,
    required this.index,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: ListTile(
        leading: const Icon(Icons.local_grocery_store, color: Colors.green),
        title: Text(fruitName),
        subtitle: Text('Item number: ${index + 1}'),
        onTap: () => onTap(fruitName),
      ),
    );
  }
}





