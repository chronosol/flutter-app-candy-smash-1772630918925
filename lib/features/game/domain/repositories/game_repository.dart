import '../entities/candy_entity.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/repositories/game_repository_impl.dart';
import '../../data/datasources/candy_datasource.dart';

final gameRepositoryProvider = Provider<GameRepository>((ref) {
  return GameRepositoryImpl(CandyDatasource());
});

abstract class GameRepository {
  Future<List<List<CandyEntity>>> fetchInitialGrid();
}
