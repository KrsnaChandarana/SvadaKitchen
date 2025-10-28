import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/recipe_provider.dart';
import '../widgets/recipe_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<String> categories = const [
    'All', 'Svādish Sps', 'Bhaji', 'Roti', 'Chawal', 'Mithai', 'Others'
  ];

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      final prov = context.read<RecipeProvider>();
      prov.fetchRecipes();
      prov.listenToFavourites();
    });
  }

  @override
  Widget build(BuildContext context) {
    final recipeProv = context.watch<RecipeProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('Svāda Recipes')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Search recipes...',
                prefixIcon: Icon(Icons.search),
                filled: true,
              ),
              onChanged: (v) => recipeProv.searchQuery = v,
            ),
          ),
          SizedBox(
            height: 48,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              scrollDirection: Axis.horizontal,
              itemBuilder: (_, i) {
                final c = categories[i];
                final selected = recipeProv.selectedCategory == c;
                return ChoiceChip(
                  label: Text(c),
                  selected: selected,
                  onSelected: (_) => recipeProv.selectedCategory = c,
                );
              },
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemCount: categories.length,
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.78,
              ),
              itemCount: recipeProv.filteredRecipes.length,
              itemBuilder: (_, i) => RecipeCard(recipe: recipeProv.filteredRecipes[i]),
            ),
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        onDestinationSelected: (i) {
          if (i == 0) return;
          if (i == 1) Navigator.pushNamed(context, '/favourites');
          if (i == 2) Navigator.pushNamed(context, '/profile');
        },
        selectedIndex: 0,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.favorite_border), selectedIcon: Icon(Icons.favorite), label: 'Favourites'),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}


