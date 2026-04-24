import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'auth_service.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final products = List.generate(5, (index) => 'Product ${index + 1}');
    final TextEditingController searchController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Screen'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ElevatedButton(
    onPressed: () {
      AuthService.isLoggedIn = false;
      context.go('/login');
    },
    child: const Text('Logout'),
  ),
  const SizedBox(height: 20),
          // Search field
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: searchController,
                  decoration: const InputDecoration(
                    labelText: 'Search products',
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: () {
                  final query = searchController.text.trim();
                  if (query.isNotEmpty) {
                    context.push('/search?q=$query');
                  }
                },
                child: const Text('Search'),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Product buttons
          ...List.generate(products.length, (index) {
            final productId = index + 1;
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: ElevatedButton(
                onPressed: () {
                  context.push('/product/$productId');
                },
                child: Text(products[index]),
              ),
            );
          }),

          const SizedBox(height: 20),

          // Navigation buttons to About and Contact
          ElevatedButton(
            onPressed: () => context.push('/about'),
            child: const Text('Go to About'),
          ),
          const SizedBox(height: 8),
          ElevatedButton(
            onPressed: () => context.push('/contact'),
            child: const Text('Go to Contact'),
          ),
        ],
      ),
    );
  }
}