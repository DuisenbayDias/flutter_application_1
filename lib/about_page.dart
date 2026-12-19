import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('О нас'), backgroundColor: Colors.brown),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.store, size: 80),
            Text('Coffee Break', style: TextStyle(fontSize: 25)),
            SizedBox(height: 10),
            Text('Работаем с 09:00 до 22:00'),
            Text('Адрес: Кофейная 99'),
            Text('Контакты: +7 777 333 22 11'),
          ],
        ),
      ),
    );
  }
}
