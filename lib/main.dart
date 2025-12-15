import 'package:favourite_example/Providers/counter_provider.dart';
import 'package:favourite_example/Providers/favorite_provider.dart';
import 'package:flutter/material.dart';
import 'package:favourite_example/Screens/counter.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(FavoriteApp());
}

class FavoriteApp extends StatelessWidget {
  const FavoriteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CounterProvider()),
        ChangeNotifierProvider(create: (_) => FavoriteProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Favoriting Example',
        home: CounterPage(),
      ),
    );
  }
}
