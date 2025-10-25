import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc/recipe_list_bloc.dart';
import 'bloc/recipe_list_event.dart';
import 'data/recipe_repository.dart';
import 'ui/list_screen.dart';
import 'ui/details_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final repo = RecipeRepository();
  runApp(RecipesApp(repository: repo));
}

class RecipesApp extends StatelessWidget {
  const RecipesApp({super.key, required this.repository});
  final RecipeRepository repository;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
      RecipeListBloc(repository: repository)..add(RecipeListStarted()),
      child: MaterialApp(
        title: 'Recipes',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
          useMaterial3: true,
        ),
        routes: {
          '/': (_) => const ListScreen(),
          DetailsScreen.routeName: (_) => const DetailsScreen(),
        },
      ),
    );
  }
}
