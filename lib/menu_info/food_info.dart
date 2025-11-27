//import 'package:flutter/material.dart';

import 'package:flutter/material.dart';

class MenuDetails{
  String name;
  String price;
  String imagepath;
  String rating;
  String description;

  MenuDetails({
    required this.name,
    required this.price,
    required this.imagepath,
    required this.rating,
    required this.description
  });
  
  String get _name => name;
  String get _price => price;
  String get _imagepathe => imagepath;
  String get _rating => rating;
  String get _description =>description;
  
}

 class PopularFood {
  String name;
  String imagepath;
  String price;
  String rating;

  PopularFood({
    required this.name,
    required this.imagepath,
    required this.price,
    required this.rating
  });

  static List <PopularFood> getpopularfood(){
    List <PopularFood> popularitem = [];

    popularitem.add(
    PopularFood(name: 'Fish Curry', 
    imagepath: 'images/fish.png', 
    price: '₹200', 
    rating: '4.9'
    )
    );

    return popularitem;
  }
}

class FoodAndCart extends ChangeNotifier{

  final List<MenuDetails> _foodinfo = [
    MenuDetails(
        name: 'Masala Dosa', 
        price:'₹120',
        imagepath: 'images/masala-dosa.png',
        rating: '4.8',
        description: 'Masala Dosa is a popular South Indian dish that has gained widespread popularity across India and internationally. It is a type of fermented crepe made from rice batter and black lentils, filled with a spiced potato mixture.Masala Dosa is not just a meal its a culinary experience that captures the essence of South Indian cuisine with its blend of textures, flavors, and aromatic spices.'
        ),
        
      MenuDetails(
        name: 'Idli', 
        price:'₹80',
        imagepath: 'images/food.png',
        rating: '4.5',
        description: ' Idli is a traditional South Indian dish that has become popular across India and beyond. It is a steamed rice cake made from a batter of fermented rice and urad dal (black gram). Idli is known for its light, fluffy texture and is often enjoyed as a breakfast item or a snack.Idli represents the essence of South Indian culinary traditions—simple yet flavorful, versatile, and enjoyed by people from diverse backgrounds. Its a comfort food that has found its way into the hearts and plates of food enthusiasts worldwide.'
        )
  ];

    //customer cart
    List<MenuDetails> _cart = [];

    //getter methods
    List<MenuDetails> get foodinfo => _foodinfo;
    List<MenuDetails> get cart => _cart;

    //add to cart
    

    //remove from cart
    void removefromcart(MenuDetails fooditem){
      _cart.remove(fooditem);
      notifyListeners();
    }


}
