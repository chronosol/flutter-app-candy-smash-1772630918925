import '../../domain/entities/candy_entity.dart';

class CandyDatasource {
  Future<List<List<CandyEntity>>> fetchInitialGrid() async {
    // Simulate network/database delay
    await Future.delayed(Duration(seconds: 1));
    return List.generate(9, (x) => List.generate(9, (y) => CandyEntity(type: _randomCandyType())));
  }

  String _randomCandyType() {
    const types = ['Heart', 'Star', 'Circle', 'Triangle', 'Square'];
    types.shuffle();
    return types.first;
  }
}
