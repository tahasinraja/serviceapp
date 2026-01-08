import 'package:flutter/material.dart';

class ServiceDetailsScreen extends StatelessWidget {
  final String categoryName;

  const ServiceDetailsScreen({super.key, required this.categoryName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(categoryName),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Services and Charges for $categoryName',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 20),
            // TODO: Replace with actual service and charge data
            const ListTile(
              title: Text('General Service'),
              trailing: Text('\$50'),
            ),
            const ListTile(
              title: Text('Oil Change'),
              trailing: Text('\$30'),
            ),
            const ListTile(
              title: Text('Tire Replacement'),
              trailing: Text('\$100'),
            ),
            const SizedBox(height: 30),
            TextFormField(
              decoration: const InputDecoration(
                labelText: 'Your Name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              decoration: const InputDecoration(
                labelText: 'Contact Number',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                // TODO: Implement booking logic
              },
              child: const Text('Book Service'),
            ),
          ],
        ),
      ),
    );
  }
}
