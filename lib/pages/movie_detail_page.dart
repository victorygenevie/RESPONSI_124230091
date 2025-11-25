import 'package:flutter/material.dart';
import 'package:movie_responsi/models/movie_model.dart';
import 'package:movie_responsi/services/local_database.dart';
import 'package:movie_responsi/services/api_service.dart';

class MovieDetailPage extends StatefulWidget {
  final String movieId;

  const MovieDetailPage({Key? key, required this.movieId}) : super(key: key);

  @override
  _MovieDetailPageState createState() => _MovieDetailPageState();
}

class _MovieDetailPageState extends State<MovieDetailPage> {
  Movie? _movie;
  bool _isLoading = true;
  bool _isFavorite = false;

  @override
  void initState() {
    super.initState();
    _loadMovieDetail();
  }

  Future<void> _loadMovieDetail() async {
    try {
      final movie = await ApiService.getMovieDetail(widget.movieId);
      final isFav = await LocalDatabase.isFavorite(widget.movieId);

      setState(() {
        _movie = movie;
        _isFavorite = isFav;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _toggleFavorite() async {
    if (_movie != null) {
      if (_isFavorite) {
        await LocalDatabase.removeFavorite(_movie!.id);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Film dihapus dari favorit'),
            backgroundColor: Colors.red,
          ),
        );
      } else {
        await LocalDatabase.addFavorite(_movie!);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Film ditambahkan ke favorit'),
            backgroundColor: Colors.green,
          ),
        );
      }

      setState(() {
        _isFavorite = !_isFavorite;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Detail Film'),
        backgroundColor: Colors.blue,
        actions: [
          IconButton(
            icon: Icon(
              _isFavorite ? Icons.favorite : Icons.favorite_border,
              color: _isFavorite ? Colors.red : null,
            ),
            onPressed: _toggleFavorite,
          ),
        ],
      ),
      body: _isLoading
          ? Center(child: CircularProgressIndicator())
          : _movie == null
              ? Center(child: Text('Film tidak ditemukan'))
              : SingleChildScrollView(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: _movie!.image.isNotEmpty
                            ? Image.network(
                                _movie!.image,
                                height: 300,
                                fit: BoxFit.cover,
                              )
                            : Container(
                                height: 300,
                                width: double.infinity,
                                color: Colors.grey[300],
                                child: Icon(Icons.movie, size: 100, color: Colors.grey[600]),
                              ),
                      ),
                      SizedBox(height: 20),
                      Text(
                        _movie!.title,
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Icon(Icons.calendar_today, size: 16, color: Colors.grey),
                          SizedBox(width: 5),
                          Text(_movie!.releaseDate),
                          SizedBox(width: 20),
                          Icon(Icons.star, size: 16, color: Colors.amber),
                          SizedBox(width: 5),
                          Text(_movie!.rating.toString()),
                        ],
                      ),
                      SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        children: _movie!.genres.map((genre) {
                          return Chip(
                            label: Text(genre),
                            backgroundColor: Colors.blue[100],
                          );
                        }).toList(),
                      ),
                      SizedBox(height: 20),
                      if (_movie!.description != null) ...[
                        Text(
                          'Sinopsis',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          _movie!.description!,
                          style: TextStyle(fontSize: 16, height: 1.5),
                        ),
                        SizedBox(height: 20),
                      ],
                      if (_movie!.director != null) ...[
                        Text(
                          'Director: ${_movie!.director!}',
                          style: TextStyle(fontSize: 16),
                        ),
                        SizedBox(height: 10),
                      ],
                      if (_movie!.duration != null) ...[
                        Text(
                          'Durasi: ${_movie!.duration!} menit',
                          style: TextStyle(fontSize: 16),
                        ),
                      ],
                    ],
                  ),
                ),
    );
  }
}
