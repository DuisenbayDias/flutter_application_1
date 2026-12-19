import 'package:flutter/material.dart';

import 'menu_data.dart';
import 'drinks_page.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Наше меню'),
        backgroundColor: Colors.brown,
      ),

      body: GridView.builder(
        padding: const EdgeInsets.all(10),

        itemCount: MenuData.categories.length,

        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),

        itemBuilder: (context, index) {
          final category = MenuData.categories[index];

          return Card(
            color: Colors.brown.shade100,

            child: InkWell(
              borderRadius: BorderRadius.circular(12),

              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DrinksPage(category: category),
                  ),
                );
              },

              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [
                    Icon(
                      index == 0
                          ? Icons.coffee
                          : index == 1
                          ? Icons.local_cafe
                          : Icons.cake,
                      size: 40,
                    ),

                    const SizedBox(height: 10),

                    Text(
                      category,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
