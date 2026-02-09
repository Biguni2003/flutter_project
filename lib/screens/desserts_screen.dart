import 'package:flutter/material.dart';
import '../widgets/category_template.dart';

class DessertsScreen extends StatelessWidget {
  const DessertsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CategoryTemplate(
      title: 'Desserts',
      foods: const [
        FoodData(
          'Chocolate Cake',
          'Rs.1200',
          'assets/images/chocolate_cake.jpg',
          'Rich chocolate layered cake with creamy frosting.',
        ),
        FoodData(
          'Strawberry Cake',
          'Rs.1300',
          'assets/images/strawberry_cake.jpg',
          'Fresh strawberry cake with soft sponge layers.',
        ),
        FoodData(
          'Ice Cream',
          'Rs.700',
          'assets/images/ice_cream.jpg',
          'Vanilla ice cream scoop served chilled.',
        ),
        FoodData(
          'Donuts',
          'Rs.900',
          'assets/images/donuts.jpg',
          'Soft donuts with rich flavour.',
        ),
        FoodData(
          'Cup Cake',
          'Rs.600',
          'assets/images/cup_cake.jpg',
          'Soft cupcakes topped with creamy icing.',
        ),
        FoodData(
          'Special Dessert',
          'Rs.1500',
          'assets/images/mustard.jpg',
          'House special mustard prepared by the chef.',
        ),
      ],
    );
  }
}
