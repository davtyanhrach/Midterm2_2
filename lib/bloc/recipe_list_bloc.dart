import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/recipe_repository.dart';
import '../models/recipe.dart';
import 'recipe_list_event.dart';
import 'recipe_list_state.dart';

class RecipeListBloc extends Bloc<RecipeListEvent, RecipeListState> {
  RecipeListBloc({required this.repository})
      : super(RecipeListState.initial(repository.getAll())) {
    on<RecipeListStarted>(_onStarted);
    on<SearchChanged>(_onSearchChanged);
    on<CategoryChanged>(_onCategoryChanged);
    on<LoadMore>(_onLoadMore);
    on<SelectRecipe>(_onSelect);
    on<ToggleFavorite>(_onToggleFavorite);
    on<HydrateFavorites>(_onHydrate);
  }

  final RecipeRepository repository;

  Future<void> _onStarted(
      RecipeListStarted event, Emitter<RecipeListState> emit) async {
    emit(RecipeListState.initial(repository.getAll()));
    add(HydrateFavorites());
  }

  void _onSearchChanged(
      SearchChanged event, Emitter<RecipeListState> emit) {
    emit(state.copyWith(search: event.query, visibleCount: 5, selected: null));
  }

  void _onCategoryChanged(
      CategoryChanged event, Emitter<RecipeListState> emit) {
    emit(state.copyWith(category: event.category, visibleCount: 5, selected: null));
  }

  void _onLoadMore(LoadMore event, Emitter<RecipeListState> emit) {
    final newCount = (state.visibleCount + 5).clamp(0, state.filtered.length);
    emit(state.copyWith(visibleCount: newCount));
  }

  void _onSelect(SelectRecipe event, Emitter<RecipeListState> emit) {
    final sel = state.all.firstWhere(
          (r) => r.id == event.id,
      orElse: () => state.selected ?? state.all.first,
    );
    emit(state.copyWith(selected: sel));
  }

  Future<void> _onToggleFavorite(
      ToggleFavorite event, Emitter<RecipeListState> emit) async {
    final next = Set<String>.from(state.favorites);
    if (!next.add(event.id)) next.remove(event.id);
    emit(state.copyWith(favorites: next));

    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('favorites', next.toList());
  }

  Future<void> _onHydrate(
      HydrateFavorites event, Emitter<RecipeListState> emit) async {
    final prefs = await SharedPreferences.getInstance();
    final stored = prefs.getStringList('favorites') ?? const <String>[];
    emit(state.copyWith(favorites: stored.toSet()));
  }
}
