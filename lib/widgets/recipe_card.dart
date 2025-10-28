import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/recipe_model.dart';
import '../providers/recipe_provider.dart';

class RecipeCard extends StatelessWidget {
  final Recipe recipe;
  const RecipeCard({super.key, required this.recipe});

  @override
  Widget build(BuildContext context) {
    final favs = context.watch<RecipeProvider>().favouriteIds;
    final isFav = favs.contains(recipe.id);
    return InkWell(
      onTap: () => Navigator.pushNamed(context, '/recipe', arguments: recipe),
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                color: Colors.orange.shade50,
                child: recipe.imageUrl.isNotEmpty
                    ? Image.network(recipe.imageUrl, fit: BoxFit.cover)
                    : const Icon(Icons.image, size: 48),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      recipe.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                  IconButton(
                    onPressed: () => context.read<RecipeProvider>().toggleFavourite(recipe),
                    icon: Icon(isFav ? Icons.favorite : Icons.favorite_border, color: isFav ? Colors.red : null),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}


