import 'package:flutter/material.dart';
import '../widgets/category_template.dart';

class BeveragesScreen extends StatelessWidget {
  const BeveragesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CategoryTemplate(
      title: 'Beverages',
      foods: const [
        FoodData('Coca Cola', 'Rs.300',
            'assets/images/coca_cola.jpg',
            'Chilled soft drink'),
        FoodData('Orange Juice', 'Rs.500',
            'assets/images/orange_juice.jpg',
            'Fresh orange juice'),
        FoodData('Milk Shake', 'Rs.700',
            'assets/images/milk_shake.jpg',
            'Creamy milk shake'),
        FoodData('Iced Coffee', 'Rs.650',
            'assets/images/iced_coffee.jpg',
            'Cold coffee'),
        FoodData('Lime Juice', 'Rs.400',
            'assets/images/lime_juice.jpg',
            'Fresh lime juice'),
        FoodData('Special Drink', 'Rs.800',
            'assets/images/strawberry_juice.jpg',
            'House special'),
      ],
    );
  }
}
