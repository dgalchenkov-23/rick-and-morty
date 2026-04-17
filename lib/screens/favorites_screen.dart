import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../services/favorites_service.dart';
import '../models/character.dart';

class FavoritesScreen extends StatefulWidget {
  @override
  _FavoritesScreenState createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  List<Character> _favoriteCharacters = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    setState(() => _isLoading = true);
    
    final favoriteIds = FavoritesService().favorites;
    final allCharacters = <Character>[];
    
    // Загружаем всех персонажей (первые 5 страниц для скорости)
    try {
      for (int page = 1; page <= 5; page++) {
        final characters = await ApiService().getCharacters(page);
        allCharacters.addAll(characters);
      }
      
      _favoriteCharacters = allCharacters
          .where((c) => favoriteIds.contains(c.id))
          .toList();
    } catch (e) {
      print('Error: $e');
    }
    
    setState(() => _isLoading = false);
  }

  void _removeFromFavorites(int id) async {
    await FavoritesService().toggleFavorite(id);
    _loadFavorites(); // Перезагружаем список
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Избранное')),
      body: _isLoading
          ? Center(child: CircularProgressIndicator())
          : _favoriteCharacters.isEmpty
              ? Center(child: Text('Нет избранных персонажей'))
              : ListView.builder(
                  itemCount: _favoriteCharacters.length,
                  itemBuilder: (context, index) {
                    final character = _favoriteCharacters[index];
                    return Card(
                      margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundImage: NetworkImage(character.image),
                        ),
                        title: Text(character.name),
                        subtitle: Text('${character.status} - ${character.species}'),
                        trailing: IconButton(
                          icon: Icon(Icons.star, color: Colors.amber),
                          onPressed: () => _removeFromFavorites(character.id),
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}