import 'package:ecommerce/model/shoe.dart';
import 'package:flutter/material.dart';

class Cart extends ChangeNotifier {

  List<Shoe> shoeShop = [
    Shoe(name: 'Air Jordan Lite', price: '240', imagepath: 'lib/images/shoe1.jpg', description: 'Air Jordans Cool shoe'),
    Shoe(name: 'Zoom Freak', price: '230', imagepath: 'lib/images/shoe2.jpg', description: 'Cool zoom freak shoe'),
    Shoe(name: 'Air Jordan Classic', price: '220', imagepath: 'lib/images/shoe3.jpg', description: 'Cool shoe'), 
    Shoe(name: 'Air Jordans', price: '250', imagepath: 'lib/images/shoe4.jpg', description: 'Air Jordans Cool shoe') 
  ]; 


  List<Shoe> userCart = [];

  List<Shoe> getShop(){
    return shoeShop;
  }

 List<Shoe> getUserCart(){
  return userCart;
 }

 void addUserCart(Shoe shoe){
  userCart.add(shoe);
  notifyListeners();
 }

 void removeUserCart(Shoe shoe){
  userCart.remove(shoe);
  notifyListeners();
 }
  
}