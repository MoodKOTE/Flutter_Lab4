import 'package:flutter/material.dart';
import 'models/anime.dart';

class AnimeCard extends StatelessWidget {

  const AnimeCard({super.key, required this.anime});
  final Anime anime;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.hardEdge,
      child: InkWell(
        onTap: () => _showDetails(context),
        child: Row(
          children: [
            _buildPoster(),
            Expanded(child: _buildInfo()),
          ],
        ),
      ),
    );
  }

  Widget _buildPoster() {
  return SizedBox(
    width: 120,
    height: 160,
    child: Image.asset(
      anime.imagePath,
      fit: BoxFit.cover,
    ),
  );
}

  Widget _buildInfo() {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTitleRow(),
          const SizedBox(height: 4),
          _buildGenre(),
          const SizedBox(height: 8),
          _buildRating(),
          const SizedBox(height: 8),
          _buildDescription(),
        ],
      ),
    );
  }

  Widget _buildTitleRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            anime.title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            overflow: TextOverflow.ellipsis,
          ),
        ),
        Text(
          '${anime.year}',
          style: const TextStyle(color: Colors.grey, fontSize: 14),
        ),
      ],
    );
  }

  Widget _buildGenre() {
    return Text(
      anime.genre,
      style: const TextStyle(fontSize: 13, color: Colors.deepPurple),
    );
  }

  Widget _buildRating() {
    return Row(
      children: [
        const Icon(Icons.star, size: 18, color: Colors.amber),
        const SizedBox(width: 4),
        Text(
          anime.rating.toStringAsFixed(1),
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
          )
        ),
      ],
    );
  }

  Widget _buildDescription() {
    return Text(
      anime.description,
      style: const TextStyle(
        fontSize: 13,
        color: Colors.black87,
      ),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );
  }

  void _showDetails(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Вы выбрали: ${anime.title}')),
    );
  }
}