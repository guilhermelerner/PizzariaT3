import 'package:cloud_firestore/cloud_firestore.dart';

class Pizzaria {
  String? id;
  String name;
  String address;
  String phone;
  String openTime;
  String closeTime;
  bool hasDelivery;
  double rating;
  String ovenType;
  String priceRange;
  String? img;

  Pizzaria({
    this.id,
    required this.name,
    required this.address,
    required this.phone,
    required this.openTime,
    required this.closeTime,
    required this.hasDelivery,
    required this.rating,
    required this.ovenType,
    required this.priceRange,
    this.img,
  });

  factory Pizzaria.fromDocument(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return Pizzaria(
      id: doc.id,
      name: data['name'] ?? '',
      address: data['address'] ?? '',
      phone: data['phone'] ?? '',
      openTime: data['openTime'] ?? '',
      closeTime: data['closeTime'] ?? '',
      hasDelivery: data['hasDelivery'] ?? false,
      rating: (data['rating'] ?? 0).toDouble(),
      ovenType: data['ovenType'] ?? 'Lenha',
      priceRange: data['priceRange'] ?? 'Padrão',
      img: data['img'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'address': address,
      'phone': phone,
      'openTime': openTime,
      'closeTime': closeTime,
      'hasDelivery': hasDelivery,
      'rating': rating,
      'ovenType': ovenType,
      'priceRange': priceRange,
      'img': img,
    };
  }
}