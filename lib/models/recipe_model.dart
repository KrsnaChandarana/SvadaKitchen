class Recipe {
  final String id;
  final String category;
  final String name;
  final String description;
  final String imageUrl;
  final String time;
  final String difficulty;
  final List<String> ingredients;
  final List<String> instructions;

  Recipe({
    required this.id,
    required this.category,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.time,
    required this.difficulty,
    required this.ingredients,
    required this.instructions,
  });

  factory Recipe.fromFirebase({required String category, required String id, required Map<String, dynamic> map}) {
    return Recipe(
      id: id,
      category: category,
      name: (map['name'] ?? '').toString(),
      description: (map['description'] ?? '').toString(),
      imageUrl: (map['image'] ?? '').toString(),
      time: (map['time'] ?? '').toString(),
      difficulty: (map['difficulty'] ?? '').toString(),
      ingredients: List<String>.from((map['ingredients'] as List? ?? const [])).map((e) => e.toString()).toList(),
      instructions: List<String>.from((map['instructions'] as List? ?? const [])).map((e) => e.toString()).toList(),
    );
  }
}


