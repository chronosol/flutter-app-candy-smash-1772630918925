import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../controllers/game_controller.dart';
import 'candy_tile.dart';

class CandyGrid extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final grid = ref.watch(gameControllerProvider.select((state) => state.grid));

    return GridView.builder(
      padding: EdgeInsets.all(16.0),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 9,
        mainAxisSpacing: 4.0,
        crossAxisSpacing: 4.0,
      ),
      itemCount: grid.length * grid.length,
      itemBuilder: (context, index) {
        final x = index % grid.length;
        final y = index ~/ grid.length;
        return CandyTile(candy: grid[x][y]);
      },
    );
  }
}
