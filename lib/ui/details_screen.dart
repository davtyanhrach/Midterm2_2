import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/recipe_list_bloc.dart';
import '../bloc/recipe_list_state.dart';
import '../models/recipe.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});
  static const routeName = '/details';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Recipe Details')),
      body: SafeArea(
        child: BlocBuilder<RecipeListBloc, RecipeListState>(
          builder: (context, state) {
            final Recipe? r = state.selected;
            if (r == null) {
              return const Center(child: Text('No recipe selected.'));
            }
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(r.title, style: Theme.of(context).textTheme.headlineMedium),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Chip(label: Text(r.category)),
                      const SizedBox(width: 12),
                      Row(
                        children: [
                          const Icon(Icons.timer, size: 18),
                          const SizedBox(width: 4),
                          Text('${r.minutes} min')
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(r.description, style: Theme.of(context).textTheme.bodyLarge),
                  const SizedBox(height: 16),
                  Text('Ingredients', style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 8),
                  ...r.ingredients
                      .map((i) => Row(children: [const Text('• '), Expanded(child: Text(i))])),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
