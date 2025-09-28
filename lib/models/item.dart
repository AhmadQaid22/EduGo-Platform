import 'package:flutter/material.dart';

class Item {
  final String label;
  final String image;
  bool isSelected;

  Item({
    required this.image,
    required this.isSelected,
    required this.label,
  });


  factory Item.fromJson(Map<String, dynamic> json) {
    return Item(
      label: json['label'] ?? '',
      image: json['image'] ?? "/images/e.jpg",
      isSelected: json['isSelected'] ?? false,
    );
  }


  Map<String, dynamic> toJson() {
    return {
      'label': label,
      'image': image,
      "isSelected" :  isSelected
    };
  }
}
