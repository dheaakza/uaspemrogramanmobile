import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/favorite_provider.dart';
import '../widgets/kemeja_card.dart';
import '../widgets/loading_widget.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favoriteProvider = context.watch<FavoriteProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Kemeja Favorit'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              favoriteProvider.loadFavorites();
            },
          ),
        ],
      ),
      body: favoriteProvider.isLoading
          ? const LoadingWidget()
          : favoriteProvider.favorites.isEmpty
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.favorite_border,
              size: 80,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 16),
            Text(
              'Belum ada favorit',
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Tambahkan kemeja ke favorit dari detail',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[500],
              ),
            ),
          ],
        ),
      )
          : RefreshIndicator(
        onRefresh: () => favoriteProvider.loadFavorites(),
        child: GridView.builder(
          padding: const EdgeInsets.all(8),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.65,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
          ),
          itemCount: favoriteProvider.favorites.length,
          itemBuilder: (context, index) {
            return KemejaCard(
              kemeja: favoriteProvider.favorites[index],
            );
          },
        ),
      ),
    );
  }
}