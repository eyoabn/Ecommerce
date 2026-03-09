import 'package:ecommerce/models/shoe.dart';
import 'package:flutter/material.dart';

class Cart extends ChangeNotifier {
  List<Shoe> shoeShop = [
    Shoe(
      name: "Zoom Freak 5",
      price: "200",
      imagePaths: "assets/images/nikethree.jpg",
      description: "Forward-thinking design with responsive cushioning for explosive movement.",
      category: "Basketball",
    ),
    Shoe(
      name: "Air Jordan 1",
      price: "250",
      imagePaths: "assets/images/niketwo.jpg",
      description: "You've got the hop and the speed — lace up in iconic Jordan style.",
      category: "Lifestyle",
    ),
    Shoe(
      name: "Air Max 270",
      price: "180",
      imagePaths: "assets/images/shoes.jfif",
      description: "Inspired by Air Max icons, delivering all-day comfort and bold style.",
      category: "Running",
    ),
    Shoe(
      name: "Nike React",
      price: "220",
      imagePaths: "assets/images/download.jfif",
      description: "Lightweight foam cushioning that keeps you bouncy all day long.",
      category: "Training",
    ),
  ];

  List<Shoe> userCart = [];

  List<Shoe> getShoeList() => shoeShop;
  List<Shoe> getUserCart() => userCart;

  int get cartItemCount => userCart.fold(0, (sum, shoe) => sum + shoe.quantity);

  double get cartTotal =>
      userCart.fold(0.0, (sum, shoe) => sum + shoe.totalPrice);

  void addItemToCart(Shoe shoe) {
    final existing = userCart.where((s) => s.name == shoe.name).toList();
    if (existing.isNotEmpty) {
      existing.first.quantity++;
    } else {
      userCart.add(
        Shoe(
          name: shoe.name,
          price: shoe.price,
          imagePaths: shoe.imagePaths,
          description: shoe.description,
          category: shoe.category,
          quantity: 1,
        ),
      );
    }
    notifyListeners();
  }

  void removeItemFromCart(Shoe shoe) {
    userCart.remove(shoe);
    notifyListeners();
  }

  void incrementQuantity(Shoe shoe) {
    shoe.quantity++;
    notifyListeners();
  }

  void decrementQuantity(Shoe shoe) {
    if (shoe.quantity > 1) {
      shoe.quantity--;
    } else {
      userCart.remove(shoe);
    }
    notifyListeners();
  }

  void clearCart() {
    userCart.clear();
    notifyListeners();
  }
}
