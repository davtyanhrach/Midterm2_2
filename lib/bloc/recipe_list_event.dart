import 'package:equatable/equatable.dart';

abstract class RecipeListEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class RecipeListStarted extends RecipeListEvent {}

class SearchChanged extends RecipeListEvent {
  final String query;
  SearchChanged(this.query);
  @override
  List<Object?> get props => [query];
}

class CategoryChanged extends RecipeListEvent {
  final String category; // 'All' or specific
  CategoryChanged(this.category);
  @override
  List<Object?> get props => [category];
}

class LoadMore extends RecipeListEvent {}

class SelectRecipe extends RecipeListEvent {
  final String id;
  SelectRecipe(this.id);
  @override
  List<Object?> get props => [id];
}

class ToggleFavorite extends RecipeListEvent {
  final String id;
  ToggleFavorite(this.id);
  @override
  List<Object?> get props => [id];
}

class HydrateFavorites extends RecipeListEvent {
}

