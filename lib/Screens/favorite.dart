import 'package:favourite_example/Providers/favorite_provider.dart';
import 'package:favourite_example/Screens/bookmark_favorite.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  @override
  Widget build(BuildContext context) {
    final favoriteProvider = Provider.of<FavoriteProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorite-Example'),
        centerTitle: true,
        backgroundColor: Colors.deepPurpleAccent,
        actions: [
          IconButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => BookMardFavorite()),
            ),
            icon: Icon(Icons.favorite, color: Colors.white),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Consumer(
              builder: (context, value, child) {
                print('building....');
                return ListView.builder(
                  itemCount: 50,
                  itemBuilder: (context, index) {
                    return ListTile(
                      onTap: () {
                        favoriteProvider.onTap(index);
                      },
                      title: Text('Item:${index + 1}'),
                      subtitle: const Text('OnTap to Favorte it'),
                      trailing: favoriteProvider.selectedItems.contains(index)
                          ? Icon(Icons.favorite, color: Colors.deepPurple)
                          : Icon(Icons.favorite_outline_outlined),
                    );
                  },
                );
              },
            ), //
          ),
        ],
      ),
    );
  }
}
