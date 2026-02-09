import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/cart_model.dart';
import '../providers/cart_provider.dart';

class FoodDetailsScreen extends StatefulWidget {
  final String name;
  final String price;
  final String image;
  final String description;

  const FoodDetailsScreen({
    super.key,
    required this.name,
    required this.price,
    required this.image,
    required this.description,
  });

  @override
  State<FoodDetailsScreen> createState() => _FoodDetailsScreenState();
}

class _FoodDetailsScreenState extends State<FoodDetailsScreen>
    with SingleTickerProviderStateMixin {
  int quantity = 1;
  List<String> selectedAddons = [];

  late AnimationController _controller;
  late Animation<double> _fade;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // ✅ FIXED ADD TO CART (PROVIDER)
  void _addToCart() {
    final cart = Provider.of<CartProvider>(context, listen: false);

    final item = CartItem(
      name: widget.name,
      basePrice: int.parse(widget.price.replaceAll('Rs.', '')),
      image: widget.image,
      quantity: quantity,
      addons: List.from(selectedAddons),
    );

    cart.addItem(item);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Added to cart')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red.shade800,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: FadeTransition(
        opacity: _fade,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // IMAGE
              Container(
                height: 260,
                width: double.infinity,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(widget.image),
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // PRICE
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: const [
                            Icon(Icons.star,
                                color: Colors.orange, size: 18),
                            SizedBox(width: 4),
                            Text('7.3'),
                          ],
                        ),
                        Text(
                          widget.price,
                          style: const TextStyle(
                            color: Colors.red,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    Text(
                      widget.name,
                      style: const TextStyle(
                          fontSize: 20, fontWeight: FontWeight.bold),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      widget.description,
                      style: const TextStyle(color: Colors.grey),
                    ),

                    const SizedBox(height: 16),

                    // QUANTITY
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Quantity',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Row(
                          children: [
                            _qtyButton(Icons.remove, () {
                              if (quantity > 1) {
                                setState(() => quantity--);
                              }
                            }),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12),
                              child: Text(quantity.toString()),
                            ),
                            _qtyButton(Icons.add, () {
                              setState(() => quantity++);
                            }),
                          ],
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // ADD ONS
                    const Text(
                      'Add Ons',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _AddonImage(
                          image: 'assets/images/addon_cheese.png',
                          selected: selectedAddons.contains('Cheese'),
                          onTap: () {
                            setState(() {
                              selectedAddons.contains('Cheese')
                                  ? selectedAddons.remove('Cheese')
                                  : selectedAddons.add('Cheese');
                            });
                          },
                        ),
                        _AddonImage(
                          image: 'assets/images/addon_sauce.png',
                          selected: selectedAddons.contains('Sauce'),
                          onTap: () {
                            setState(() {
                              selectedAddons.contains('Sauce')
                                  ? selectedAddons.remove('Sauce')
                                  : selectedAddons.add('Sauce');
                            });
                          },
                        ),
                        _AddonImage(
                          image: 'assets/images/addon_drink.png',
                          selected: selectedAddons.contains('Drink'),
                          onTap: () {
                            setState(() {
                              selectedAddons.contains('Drink')
                                  ? selectedAddons.remove('Drink')
                                  : selectedAddons.add('Drink');
                            });
                          },
                        ),
                      ],
                    ),

                    const SizedBox(height: 30),

                    // ADD TO CART
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red.shade800,
                          padding:
                          const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        onPressed: _addToCart,
                        child: const Text('Add to Cart'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _qtyButton(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: CircleAvatar(
        radius: 14,
        backgroundColor: Colors.red.shade100,
        child: Icon(icon, size: 16, color: Colors.red),
      ),
    );
  }
}

// ADDON IMAGE
class _AddonImage extends StatelessWidget {
  final String image;
  final bool selected;
  final VoidCallback onTap;

  const _AddonImage({
    required this.image,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 55,
        width: 55,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: selected ? Colors.red : Colors.transparent,
            width: 2,
          ),
          image: DecorationImage(
            image: AssetImage(image),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
