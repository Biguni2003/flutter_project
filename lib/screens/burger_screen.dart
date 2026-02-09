import 'package:flutter/material.dart';
import '../widgets/category_template.dart';

class BurgerScreen extends StatelessWidget {
  const BurgerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CategoryTemplate(
      title: 'Burgers',
      foods: const [
        FoodData('Cheese Burger', 'Rs.1100',
            'assets/images/cheese_burger.png',
            'Big juicy beef burger with melted cheese'),
        FoodData('Chicken Burger', 'Rs.1300',
            'assets/images/chicken_burger.png',
            'Crispy chicken burger with sauce'),
        FoodData('Double Burger', 'Rs.1600',
            'assets/images/double_burger.jpg',
            'Double patty burger'),
        FoodData('Spicy Burger', 'Rs.1400',
            'assets/images/spicy_burger.jpg',
            'Hot & spicy burger'),
        FoodData('Classic Burger', 'Rs.1000',
            'assets/images/classic_burger.jpg',
            'Classic beef burger'),
        FoodData('BBQ Burger', 'Rs.1500',
            'assets/images/bbq_burger.jpg',
            'Smoky BBQ burger'),
      ],
    );
  }
}
