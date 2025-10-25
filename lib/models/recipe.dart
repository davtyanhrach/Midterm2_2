import 'package:equatable/equatable.dart';

class Recipe extends Equatable {
  final String id;
  final String title;
  final String category;
  final String description;
  final List<String> ingredients;
  final int minutes;

  const Recipe({
    required this.id,
    required this.title,
    required this.category,
    required this.description,
    required this.ingredients,
    required this.minutes,
  });

  @override
  List<Object?> get props =>
      [id, title, category, description, ingredients, minutes];
}
