import 'package:favourite_example/Providers/favorite_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class BookMardFavorite extends StatefulWidget {
  const BookMardFavorite({super.key});

  @override
  State<BookMardFavorite> createState() => _BookMardFavoriteState();
}

class _BookMardFavoriteState extends State<BookMardFavorite> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurpleAccent,
        title: const Text('BookMarked Favorites'),
        centerTitle: true,
      ),
      body: Consumer<FavoriteProvider>(
        builder: (context, favoriteProvider, child) {
          final favoriteItems = favoriteProvider.selectedItems;
          if (favoriteItems.isEmpty) {
            return const Center(child: Text('No favorite items added yet.'));
          }
          return ListView.builder(
            itemCount: favoriteItems.length,
            itemBuilder: (context, index) {
              final itemIndex = favoriteItems[index];

              return ListTile(
                title: Text('Item: ${itemIndex + 1}'),
                subtitle: const Text('Tap to remove from favorites'),
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () {
                    favoriteProvider.onTap(itemIndex);
                  },
                ),
                onTap: () {
                  favoriteProvider.onTap(itemIndex);
                },
              );
            },
          );
        },
      ),
    );
  }
}
