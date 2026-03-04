import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/usecases/start_game_usecase.dart';
import '../states/game_state.dart';

final gameControllerProvider = StateNotifierProvider<GameController, GameState>((ref) {
  return GameController(ref.read(startGameUsecaseProvider));
});

class GameController extends StateNotifier<GameState> {
  final StartGameUsecase _startGameUsecase;

  GameController(this._startGameUsecase) : super(GameState.initial()) {
    _startGame();
  }

  Future<void> _startGame() async {
    state = state.copyWith(isLoading: true);
    final grid = await _startGameUsecase.start();
    state = state.copyWith(isLoading: false, grid: grid);
  }
}
