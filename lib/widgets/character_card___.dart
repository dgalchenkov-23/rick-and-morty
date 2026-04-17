import 'package:flutter/material.dart';
import 'package:riverpod/riverpod.dart';
import '../models/character.dart';
import '../providers/favorites_provider.dart';

class CharacterCard extends ConsumerWidget {
  final Character character;

  CharacterCard({required this.character});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isFavorite = ref.watch(favoritesProvider).contains(character.id);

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
          onPressed: () {
            ref.read(favoritesProvider.notifier).toggle(character.id);
          },
        ),
      ),
    );
  }
}