import 'package:flutter/material.dart';

import 'menu_data.dart';

class DrinksPage extends StatelessWidget {
  final String category;

  const DrinksPage({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    final List<MenuItem> drinks = MenuData.products[category] ?? [];

    return Scaffold(
      appBar: AppBar(title: Text(category), backgroundColor: Colors.brown),

      body: ListView.builder(
        padding: const EdgeInsets.all(10),

        itemCount: drinks.length,

        itemBuilder: (context, index) {
          final drink = drinks[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 10),

            child: ListTile(
              contentPadding: const EdgeInsets.all(15),

              title: Text(
                drink.name,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),

              trailing: Text(
                '${drink.price} ₸',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
