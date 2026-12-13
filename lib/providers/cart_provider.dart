import 'package:flutter/material.dart';
import '../db_helper.dart';

class CartProvider extends ChangeNotifier {

  List<Map<String, dynamic>> _cartItems = [];
  List<Map<String, dynamic>> get cartItems => _cartItems;


  Future<void> loadCart() async {
    _cartItems = await DBHelper.getCartItems();
    notifyListeners();
  }


  Future<void> addToCart(String name, String image, String description, double price) async {
    int existingIndex = _cartItems.indexWhere((item) => item['name'] == name);

    if (existingIndex >= 0) {
      int currentQty = _cartItems[existingIndex]['quantity'];
      await DBHelper.updateQuantity(name, currentQty + 1);
    } else {
      await DBHelper.insertCartItem({
        'name': name,
        'image': image,
        'description': description,
        'price': price,
        'quantity': 1,
      });
    }
    await loadCart();
  }


  Future<void> updateQuantity(String name, int quantity) async {
    if (quantity <= 0) {
      await DBHelper.deleteCartItem(name);
    } else {
      await DBHelper.updateQuantity(name, quantity);
    }
    await loadCart();
  }


  Future<void> removeItem(String name) async {
    await DBHelper.deleteCartItem(name);
    await loadCart();
  }
}