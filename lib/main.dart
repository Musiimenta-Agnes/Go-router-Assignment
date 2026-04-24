import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'home.dart';
import 'contact.dart';
import 'about.dart';
import 'product.dart';
import 'search.dart';
import 'login.dart';
import 'auth_service.dart';

void main() {
  runApp(const MyApp());
}

// 🔹 GoRouter setup
final GoRouter _router = GoRouter(
  routes: [
    // Home
    GoRoute(
      path: '/',
      builder: (context, state) => const HomeScreen(),
    ),
    // Login
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),
    // Contact
    GoRoute(
      path: '/contact',
      builder: (context, state) => const ContactScreen(),
    ),
    // About
    GoRoute(
      path: '/about',
      builder: (context, state) => const AboutScreen(),
    ),
    // Product dynamic route
    GoRoute(
      path: '/product/:id',
      builder: (context, state) {
        final id = state.pathParameters['id'] ?? 'unknown';
        return ProductScreen(productId: id);
      },
    ),
    // Search route with query parameter
    GoRoute(
      path: '/search',
      builder: (context, state) {
        final query = state.uri.queryParameters['q'] ?? '';
        return SearchScreen(query: query);
      },
    ),
  ],

  // 🔹 Redirect logic for authentication
  redirect: (context, state) {
    final loggedIn = AuthService.isLoggedIn;
    final loggingIn = state.uri.toString() == '/login';

    if (!loggedIn && !loggingIn) return '/login'; // not logged in → login
    if (loggedIn && loggingIn) return '/';        // logged in → home
    return null; // no redirect
  },
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: _router,
      debugShowCheckedModeBanner: false,
    );
  }
}