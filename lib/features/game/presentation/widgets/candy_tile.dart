import 'package:flutter/material.dart';
import '../../domain/entities/candy_entity.dart';

class CandyTile extends StatelessWidget {
  final CandyEntity candy;

  CandyTile({required this.candy});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},  // Handle candy tap
      child: AnimatedContainer(
        duration: Duration(milliseconds: 300),
        decoration: BoxDecoration(
          color: Colors.primaries[candy.type.hashCode % Colors.primaries.length].shade200,
          shape: BoxShape.circle,
        ),
        child: Center(
          child: Text(
            candy.type,
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
