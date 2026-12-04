import 'package:flutter/material.dart';

abstract class Drink {
  String name;
  int price;

  Drink({required this.name, required this.price});

  void showDescription();
}

class Coffee extends Drink {
  String size;
  bool milk;

  Coffee({
    required super.name,
    required super.price,
    required this.size,
    required this.milk,
  });

  @override
  void showDescription() {
    print('Кофе $name, размер: $size, молоко: $milk');
  }
}

class Tea extends Drink {
  String teaType;

  Tea({required super.name, required super.price, required this.teaType});

  @override
  void showDescription() {
    print('Чай $name, тип: $teaType');
  }
}

class Order {
  final List<Drink> items = [];

  String? promoCode;

  Order({this.promoCode});

  void addDrink(Drink drink) {
    items.add(drink);
    print('${drink.name} добавлен в заказ');
  }

  int calculateSubtotal() {
    int sum = 0;

    for (var drink in items) {
      sum = sum + drink.price;
    }

    return sum;
  }

  int calculateDiscount() {
    if (promoCode == 'DIAS2000') {
      return calculateSubtotal() * 10 ~/ 100;
    }

    return 0;
  }

  int calculateTotal() {
    int subtotal = calculateSubtotal();
    int discount = calculateDiscount();

    return subtotal - discount;
  }

  void printReceipt() {
    print('\n===== COFFEE BREAK =====');

    for (var drink in items) {
      print('\n${drink.name} — ${drink.price} тг');
      drink.showDescription();
    }

    print('\n-----------------------');
    print('Сумма: ${calculateSubtotal()} тг');
    print('Скидка: ${calculateDiscount()} тг');
    print('Итого: ${calculateTotal()} тг');
    print('=======================');
  }
}

abstract class Payment {
  void pay(int amount);
}

class CardPayment extends Payment {
  @override
  void pay(int amount) {
    print('Оплата картой: $amount тг');
    print('Оплата прошла успешно!');
  }
}

class CashPayment extends Payment {
  @override
  void pay(int amount) {
    print('Оплата наличными: $amount тг');
    print('Оплата прошла успешно!');
  }
}

void main() {
  Coffee espresso = Coffee(
    name: 'Эспрессо',
    price: 920,
    size: 'Маленький',
    milk: false,
  );

  Coffee latte = Coffee(
    name: 'Латте',
    price: 1650,
    size: 'Большой',
    milk: true,
  );

  Tea greenTea = Tea(name: 'Зеленый чай', price: 700, teaType: 'Зеленый');

  Order order = Order(promoCode: 'DIAS2000');

  order.addDrink(espresso);
  order.addDrink(latte);
  order.addDrink(greenTea);

  order.printReceipt();

  Payment payment = CardPayment();

  payment.pay(order.calculateTotal());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(body: Center(child: Text('Hello World!'))),
    );
  }
}
