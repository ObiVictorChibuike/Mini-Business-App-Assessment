import 'package:flutter/material.dart';
import 'package:mini_business_app_assessment/features/businesses/domain/entities/business.dart';

class BusinessDetailPage extends StatelessWidget {
  final Business business;
  const BusinessDetailPage({required this.business, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(business.name),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            ListTile(
              title: const Text('Location'),
              subtitle: Text(business.location),
            ),
            ListTile(
              title: const Text('Contact'),
              subtitle: Text(business.contact),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Would call ${business.contact}')));
              },
              icon: const Icon(Icons.call),
              label: const Text('Call'),
            )
          ],
        ),
      ),
    );
  }
}