import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../widgets/candy_grid.dart';
import '../controllers/game_controller.dart';

class GameScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final gameState = ref.watch(gameControllerProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text('Candy Smash - Play'),
      ),
      body: gameState.isLoading
          ? Center(child: CircularProgressIndicator())
          : CandyGrid(),
    );
  }
}
