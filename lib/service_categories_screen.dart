import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ServiceCategoriesScreen extends StatelessWidget {
  const ServiceCategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance.collection('service_categories').snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return const Center(child: Text('Something went wrong'));
        }

        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        final categories = snapshot.data!.docs;

        return GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemCount: categories.length,
          itemBuilder: (context, index) {
            final category = categories[index];
            final categoryName = category['name'];
            final categoryIcon = category['icon'];

            return GestureDetector(
              onTap: () {
                context.go('/category/$categoryName');
              },
              child: Card(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(getIconData(categoryIcon), size: 48),
                    const SizedBox(height: 8),
                    Text(categoryName, style: Theme.of(context).textTheme.titleMedium),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  IconData getIconData(String iconName) {
    switch (iconName) {
      case 'motorcycle':
        return Icons.motorcycle;
      case 'directions_car':
        return Icons.directions_car;
      case 'local_shipping':
        return Icons.local_shipping;
      case 'directions_bus':
        return Icons.directions_bus;
      case 'local_taxi':
        return Icons.local_taxi;
      default:
        return Icons.handyman; // Default icon
    }
  }
}
