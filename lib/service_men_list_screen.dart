import 'package:flutter/material.dart';

class ServiceMenListScreen extends StatelessWidget {
  final String categoryId;

  const ServiceMenListScreen({super.key, required this.categoryId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Service Men for Category $categoryId'),
      ),
      body: const Center(
        child: Text('A list of service men will be displayed here.'),
      ),
    );
  }
}
