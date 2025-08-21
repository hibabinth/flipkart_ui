import 'package:flutter/material.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  final List<CategoryItem> categories = [
    CategoryItem('Top Offers', Icons.local_offer, Colors.red),
    CategoryItem('Grocery', Icons.shopping_basket, Colors.green),
    CategoryItem('Mobiles', Icons.phone_android, Colors.blue),
    CategoryItem('Fashion', Icons.checkroom, Colors.purple),
    CategoryItem('Electronics', Icons.tv, Colors.blue),
    CategoryItem('Home', Icons.home, Colors.orange),
    CategoryItem('Personal Care', Icons.face, Colors.pink),
    CategoryItem('Appliances', Icons.kitchen, Colors.green),
    CategoryItem('Toys & Baby', Icons.toys, Colors.brown),
    CategoryItem('Furniture', Icons.chair, Colors.grey),
    CategoryItem('Flights & Hotels', Icons.flight, Colors.blue),
    CategoryItem('Insurance', Icons.security, Colors.blue),
    CategoryItem('Sports', Icons.sports_cricket, Colors.green),
    CategoryItem('Nutrition & more', Icons.fitness_center, Colors.red),
    CategoryItem('Bikes & Cars', Icons.directions_car, Colors.red),
    CategoryItem('Gift Cards', Icons.card_giftcard, Colors.orange),
    CategoryItem('Medicines', Icons.local_pharmacy, Colors.blue),
    CategoryItem('Home Services', Icons.build, Colors.yellow),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.blue[700],
        elevation: 10,
        title: const Text(
          'All Categories',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),

            // Categories Grid
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  childAspectRatio: 0.8,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 16,
                ),
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  return CategoryCard(category: categories[index]);
                },
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class CategoryItem {
  final String name;
  final IconData icon;
  final Color color;

  CategoryItem(this.name, this.icon, this.color);
}

class CategoryCard extends StatelessWidget {
  final CategoryItem category;

  const CategoryCard({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Handle category tap
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${category.name} tapped!'),
            duration: const Duration(seconds: 1),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              spreadRadius: 1,
              blurRadius: 3,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: category.color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(25),
              ),
              child: Icon(category.icon, size: 28, color: category.color),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Text(
                category.name,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
