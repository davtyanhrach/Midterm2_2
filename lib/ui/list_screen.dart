import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/recipe_list_bloc.dart';
import '../bloc/recipe_list_event.dart';
import '../bloc/recipe_list_state.dart';
import 'details_screen.dart';

class ListScreen extends StatefulWidget {
  const ListScreen({super.key});

  @override
  State<ListScreen> createState() => _ListScreenState();
}

class _ListScreenState extends State<ListScreen> {
  final _controller = ScrollController();

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onScroll);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onScroll() {
    final bloc = context.read<RecipeListBloc>();
    if (_controller.position.pixels >=
        _controller.position.maxScrollExtent - 200 &&
        bloc.state.hasMore) {
      bloc.add(LoadMore());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recipes'),
      ),
      body: SafeArea(
        child: BlocBuilder<RecipeListBloc, RecipeListState>(
          builder: (context, state) {
            final visible = state.filtered.take(state.visibleCount).toList();
            final allCats = ['All', ...{for (final r in state.all) r.category}];

            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Search recipes by title...',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onChanged: (v) =>
                        context.read<RecipeListBloc>().add(SearchChanged(v)),
                  ),
                ),
                SizedBox(
                  height: 44,
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (_, i) {
                      final cat = allCats[i];
                      final selected = state.category == cat;
                      return ChoiceChip(
                        label: Text(cat),
                        selected: selected,
                        onSelected: (_) => context
                            .read<RecipeListBloc>()
                            .add(CategoryChanged(cat)),
                      );
                    },
                    separatorBuilder: (_, __) => const SizedBox(width: 8),
                    itemCount: allCats.length,
                  ),
                ),
                const SizedBox(height: 8),
                Expanded(
                  child: ListView.separated(
                    controller: _controller,
                    itemCount: visible.length + (state.hasMore ? 1 : 0),
                    separatorBuilder: (_, __) => const Divider(height: 1),
                    itemBuilder: (context, index) {
                      if (index >= visible.length) {
                        return const Padding(
                          padding: EdgeInsets.all(16.0),
                          child: Center(child: CircularProgressIndicator()),
                        );
                      }
                      final r = visible[index];
                      final fav = state.favorites.contains(r.id);
                      return ListTile(
                        title: Text(r.title),
                        subtitle: Text('${r.category} • ${r.minutes} min'),
                        trailing: IconButton(
                          icon: Icon(fav ? Icons.star : Icons.star_border),
                          onPressed: () => context
                              .read<RecipeListBloc>()
                              .add(ToggleFavorite(r.id)),
                        ),
                        onTap: () {
                          context
                              .read<RecipeListBloc>()
                              .add(SelectRecipe(r.id));
                          Navigator.pushNamed(
                              context, DetailsScreen.routeName);
                        },
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
