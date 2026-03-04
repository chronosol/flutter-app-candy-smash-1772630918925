import '../../domain/entities/candy_entity.dart';
import '../../domain/repositories/game_repository.dart';
import '../datasources/candy_datasource.dart';

class GameRepositoryImpl implements GameRepository {
  final CandyDatasource _datasource;

  GameRepositoryImpl(this._datasource);

  @override
  Future<List<List<CandyEntity>>> fetchInitialGrid() {
    return _datasource.fetchInitialGrid();
  }
}
