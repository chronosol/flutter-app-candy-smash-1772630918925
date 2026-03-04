import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Candy Smash'),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () => context.go('/game'),
          child: Text('Start Game'),
        ),
      ),
    );
  }
}
