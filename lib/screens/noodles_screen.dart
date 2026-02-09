import 'package:flutter/material.dart';
import '../widgets/category_template.dart';

class NoodlesScreen extends StatelessWidget {
  const NoodlesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CategoryTemplate(
      title: 'Noodles',
      foods: const [
        FoodData('Veg Noodles', 'Rs.900',
            'assets/images/veg_noodles.jpg',
            'Vegetable noodles'),
        FoodData('Chicken Noodles', 'Rs.1200',
            'assets/images/chicken_noodles.jpg',
            'Chicken noodles'),
        FoodData('Seafood Noodles', 'Rs.1500',
            'assets/images/seafood_noodles.jpg',
            'Seafood noodles'),
        FoodData('Spicy Noodles', 'Rs.1000',
            'assets/images/spicy_noodles.jpg',
            'Extra spicy noodles'),
        FoodData('Egg Noodles', 'Rs.950',
            'assets/images/egg_noodles.jpg',
            'Egg noodles'),
        FoodData('Special Noodles', 'Rs.1600',
            'assets/images/special_noodles.jpg',
            'Chef special'),
      ],
    );
  }
}
