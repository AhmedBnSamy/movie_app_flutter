import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../data/domain/entities/movie.dart';
import '../../../../core/constants/api_constant.dart';

class MovieListItem extends Widget {
  final Movie movie;
  final VoidCallback onTap;

  const MovieListItem({
    super.key,
    required this.movie,
    required this.onTap,
  });

  @override
  Element createElement() => _MovieListItemElement(this);
}

class _MovieListItemElement extends ComponentElement {
  _MovieListItemElement(MovieListItem super.widget);

  @override
  MovieListItem get widget => super.widget as MovieListItem;

  @override
  Widget build() {
    return InkWell(
      onTap: widget.onTap,
      child: Container(
        color: Theme.of(this).cardTheme.color,
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Movie Poster
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: widget.movie.posterPath != null
                  ? CachedNetworkImage(
                      imageUrl: '${ApiConstants.imageBaseUrl}${widget.movie.posterPath}',
                      width: 60,
                      height: 90,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Container(
                        width: 60,
                        height: 90,
                        color: Colors.grey[300],
                        child: const Center(
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      ),
                      errorWidget: (context, url, error) => Container(
                        width: 60,
                        height: 90,
                        color: Colors.grey[300],
                        child: Icon(
                          Icons.movie,
                          size: 40,
                          color: Colors.grey[600],
                        ),
                      ),
                    )
                  : Container(
                      width: 60,
                      height: 90,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        Icons.movie,
                        size: 40,
                        color: Colors.grey[600],
                      ),
                    ),
            ),
            const SizedBox(width: 16),
            // Movie Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Movie Title
                  Text(
                    widget.movie.title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  // Rating and Genre Row
                  Row(
                    children: [
                      // Rating Badge
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.orange,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          '${widget.movie.voteAverage.toStringAsFixed(1)}/10',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      // Genre
                      Expanded(
                        child: Text(
                          widget.movie.genreNames.isNotEmpty
                              ? widget.movie.genreNames.first
                              : 'Unknown',
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 14,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
