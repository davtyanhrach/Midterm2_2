import 'package:equatable/equatable.dart';
import '../models/recipe.dart';

class RecipeListState extends Equatable {
  final List<Recipe> all;
  final String search;
  final String category;
  final int visibleCount;
  final Set<String> favorites;
  final Recipe? selected;

  const RecipeListState({
    required this.all,
    required this.search,
    required this.category,
    required this.visibleCount,
    required this.favorites,
    required this.selected,
  });

  List<Recipe> get filtered {
    final lower = search.toLowerCase();
    return all.where((r) {
      final okTitle = r.title.toLowerCase().contains(lower);
      final okCat = category == 'All' || r.category == category;
      return okTitle && okCat;
    }).toList(growable: false);
  }

  bool get hasMore => visibleCount < filtered.length;

  RecipeListState copyWith({
    List<Recipe>? all,
    String? search,
    String? category,
    int? visibleCount,
    Set<String>? favorites,
    Recipe? selected,
  }) =>
      RecipeListState(
        all: all ?? this.all,
        search: search ?? this.search,
        category: category ?? this.category,
        visibleCount: visibleCount ?? this.visibleCount,
        favorites: favorites ?? this.favorites,
        selected: selected,
      );

  @override
  List<Object?> get props =>
      [all, search, category, visibleCount, favorites, selected];

  factory RecipeListState.initial(List<Recipe> all) => RecipeListState(
    all: all,
    search: '',
    category: 'All',
    visibleCount: 5,
    favorites: <String>{},
    selected: null,
  );
}
