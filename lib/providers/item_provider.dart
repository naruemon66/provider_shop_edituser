import 'package:flutter/material.dart';
import 'package:provider_shop_edituser/models/item.dart';

class ItemProvider extends ChangeNotifier {
  final List<Item> _items = [
    Item(
      id: 'i1',
      name: 'ปากกาสีแดง',
      description: 'หมึกเจล เขียนลื่น',
      price: 25.0,
    ),
    Item(
      id: 'i2',
      name: 'สมุดบันทึกปกแข็ง',
      description: 'ขนาด A4, 150 แกรม',
      price: 89.0,
    ),
    Item(
      id: 'i3',
      name: 'แม็กเย็บกระดาษ',
      description: 'ขนาดเล็ก, สีชมพู',
      price: 30.0,
    ),
  ];

  List<Item> get items => _items;

  Item findById(String id) {
    return _items.firstWhere((item) => item.id == id);
  }

  void updateItem(String id, Item newItemData) {
    final itemIndex = _items.indexWhere((item) => item.id == id);
    if (itemIndex >= 0) {
      _items[itemIndex] = newItemData;
      notifyListeners();
    }
  }
}
