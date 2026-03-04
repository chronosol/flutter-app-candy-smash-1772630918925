import '../repositories/game_repository.dart';
import '../../presentation/states/game_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final startGameUsecaseProvider = Provider((ref) => StartGameUsecase(ref.read(gameRepositoryProvider)));

class StartGameUsecase {
  final GameRepository _repository;

  StartGameUsecase(this._repository);

  Future<List<List<CandyEntity>>> start() async {
    return await _repository.fetchInitialGrid();
  }
}
