import 'package:flutter/material.dart';
import '../../../domain/entities/candy_entity.dart';

class GameState {
  final bool isLoading;
  final List<List<CandyEntity>> grid;

  GameState({required this.isLoading, required this.grid});

  factory GameState.initial() => GameState(isLoading: false, grid: List.generate(9, (index) => List.generate(9, (index) => CandyEntity(type: ''))));

  GameState copyWith({bool? isLoading, List<List<CandyEntity>>? grid}) {
    return GameState(
      isLoading: isLoading ?? this.isLoading,
      grid: grid ?? this.grid,
    );
  }
}
