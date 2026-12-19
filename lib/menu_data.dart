class MenuItem {
  final String name;
  final int price;

  const MenuItem({required this.name, required this.price});
}

class MenuData {
  static const List<String> categories = ['Кофейные напитки', 'Чай', 'Десерты'];

  static const Map<String, List<MenuItem>> products = {
    'Кофейные напитки': [
      MenuItem(name: 'Эспрессо', price: 920),
      MenuItem(name: 'Капучино', price: 1560),
      MenuItem(name: 'Латте', price: 1650),
      MenuItem(name: 'Американо', price: 1150),
      MenuItem(name: 'Мокка', price: 1370),
    ],

    'Чай': [
      MenuItem(name: 'Зелёный чай', price: 900),
      MenuItem(name: 'Чёрный чай', price: 800),
      MenuItem(name: 'Холодный чай', price: 1100),
    ],

    'Десерты': [
      MenuItem(name: 'Чизкейк', price: 3260),
      MenuItem(name: 'Эклер', price: 1360),
      MenuItem(name: 'Наполеон', price: 2200),
    ],
  };
}
