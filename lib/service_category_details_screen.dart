import 'package:flutter/material.dart';

class ServiceCategoryDetailsScreen extends StatelessWidget {
  final String categoryId;

  const ServiceCategoryDetailsScreen({super.key, required this.categoryId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Category $categoryId'),
      ),
      body: const Center(
        child: Text('Details of the service category will be displayed here.'),
      ),
    );
  }
}
