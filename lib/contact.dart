import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contact Screen'),
      ),
      body: Center(
        child: Column(
          
          children: [
            ElevatedButton(
              onPressed: () {
                context.pop(); 
              },
              child: const Text('Back to Home'),
            ),

            const SizedBox(height: 10), 

            ElevatedButton(
              onPressed: () {
                context.push('/about');
              },
              child: const Text('Go to About'),
            ),
          ],
        ),
      ),
    );
  }
}