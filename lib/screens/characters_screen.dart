import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../services/favorites_service.dart';
import '../models/character.dart';

class CharactersScreen extends StatefulWidget {
  @override
  _CharactersScreenState createState() => _CharactersScreenState();
}

class _CharactersScreenState extends State<CharactersScreen> {
  List<Character> _characters = [];
  bool _isLoading = false;
  bool _isFirstLoad = true;
  int _currentPage = 1;
  bool _hasMore = true;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _initFavoritesAndLoad();
    _scrollController.addListener(_onScroll);
  }

  Future<void> _initFavoritesAndLoad() async {
    await FavoritesService().loadFavorites();
    await _loadCharacters();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200) {
      _loadCharacters();
    }
  }

  Future<void> _loadCharacters() async {
    if (_isLoading || !_hasMore) return;
    
    setState(() => _isLoading = true);
    
    try {
      final newCharacters = await ApiService().getCharacters(_currentPage);
      setState(() {
        if (newCharacters.isNotEmpty) {
          _characters.addAll(newCharacters);
          _currentPage++;
        } else {
          _hasMore = false;
        }
        _isLoading = false;
        _isFirstLoad = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
        _isFirstLoad = false;
      });
    }
  }

  void _toggleFavorite(int id) async {
    await FavoritesService().toggleFavorite(id);
    setState(() {}); // Перерисовываем экран
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Персонажи')),
      body: _isFirstLoad
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              controller: _scrollController,
              itemCount: _characters.length + (_hasMore ? 1 : 0),
              itemBuilder: (context, index) {
                if (index == _characters.length) {
                  return Padding(
                    padding: EdgeInsets.all(16),
                    child: Center(
                      child: SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    ),
                  );
                }
                final character = _characters[index];
                final isFavorite = FavoritesService().isFavorite(character.id);
                
                return Card(
                  margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundImage: NetworkImage(character.image),
                    ),
                    title: Text(character.name),
                    subtitle: Text('${character.status} - ${character.species}'),
                    trailing: IconButton(
                      icon: Icon(
                        isFavorite ? Icons.star : Icons.star_border,
                        color: isFavorite ? Colors.amber : Colors.grey,
                      ),
                      onPressed: () => _toggleFavorite(character.id),
                    ),
                  ),
                );
              },
            ),
    );
  }
}