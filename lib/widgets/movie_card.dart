import 'package:flutter/material.dart';
import 'package:movie_responsi/models/movie_model.dart';
import 'package:movie_responsi/services/local_database.dart';
import '../pages/movie_detail_page.dart';

class MovieCard extends StatefulWidget {
  final Movie movie;
  final VoidCallback? onFavoriteChanged;

  const MovieCard({Key? key, required this.movie, this.onFavoriteChanged}) : super(key: key);

  @override
  _MovieCardState createState() => _MovieCardState();
}

class _MovieCardState extends State<MovieCard> {
  bool _isFavorite = false;

  @override
  void initState() {
    super.initState();
    _checkFavoriteStatus();
  }

  Future<void> _checkFavoriteStatus() async {
    final isFav = await LocalDatabase.isFavorite(widget.movie.id);
    setState(() {
      _isFavorite = isFav;
    });
  }

  Future<void> _toggleFavorite() async {
    if (_isFavorite) {
      await LocalDatabase.removeFavorite(widget.movie.id);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Dihapus dari favorit'),
          backgroundColor: Colors.red,
        ),
      );
    } else {
      await LocalDatabase.addFavorite(widget.movie);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Ditambahkan ke favorit'),
          backgroundColor: Colors.green,
        ),
      );
    }

    setState(() {
      _isFavorite = !_isFavorite;
    });
    widget.onFavoriteChanged?.call();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: ListTile(
        leading: widget.movie.image.isNotEmpty
            ? Image.network(
                widget.movie.image,
                width: 50,
                height: 70,
                fit: BoxFit.cover,
              )
            : Container(
                width: 50,
                height: 70,
                color: Colors.grey[300],
                child: Icon(Icons.movie),
              ),
        title: Text(
          widget.movie.title,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${widget.movie.releaseDate} • ⭐ ${widget.movie.rating}'),
            Wrap(
              children: widget.movie.genres.take(2).map((genre) {
                return Container(
                  margin: EdgeInsets.only(right: 5, top: 2),
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: Color(0xFF87CEEB).withOpacity(0.2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    genre,
                    style: TextStyle(fontSize: 12),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
        trailing: IconButton(
          icon: Icon(
            _isFavorite ? Icons.favorite : Icons.favorite_border,
            color: _isFavorite ? Colors.red : Colors.grey,
          ),
          onPressed: _toggleFavorite,
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => MovieDetailPage(movieId: widget.movie.id),
            ),
          );
        },
      ),
    );
  }
}