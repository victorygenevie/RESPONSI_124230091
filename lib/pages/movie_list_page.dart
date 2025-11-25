import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:movie_responsi/services/api_service.dart';
import 'package:movie_responsi/models/movie_model.dart';
import 'package:movie_responsi/widgets/movie_card.dart';
import 'package:movie_responsi/widgets/genre_filter.dart';
import 'favorite_page.dart';

class MovieListPage extends StatefulWidget {
  @override
  _MovieListPageState createState() => _MovieListPageState();
}

class _MovieListPageState extends State<MovieListPage> {
  List<Movie> _movies = [];
  List<Movie> _filteredMovies = [];
  String _username = '';
  bool _isLoading = true;
  String? _selectedGenre;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _username = prefs.getString('username') ?? 'User';
    });

    try {
      final movies = await ApiService.getMovies();
      setState(() {
        _movies = movies;
        _filteredMovies = movies;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _filterByGenre(String? genre) {
    setState(() {
      _selectedGenre = genre;
      if (genre == null) {
        _filteredMovies = _movies;
      } else {
        _filteredMovies = _movies.where((movie) => movie.genres.contains(genre)).toList();
      }
    });
  }

  List<String> _getAllGenres() {
    Set<String> genres = {};
    for (var movie in _movies) {
      genres.addAll(movie.genres);
    }
    return genres.toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Halo, $_username'),
        backgroundColor: Color(0xFF87CEEB),
        actions: [
          IconButton(
            icon: Icon(Icons.favorite),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => FavoritePage()),
              );
            },
          ),
        ],
      ),
      backgroundColor: Colors.white,
      body: Column(
        children: [
          GenreFilter(
            genres: _getAllGenres(),
            selectedGenre: _selectedGenre,
            onGenreSelected: _filterByGenre,
          ),
          Expanded(
            child: _isLoading
                ? Center(child: CircularProgressIndicator())
                : _filteredMovies.isEmpty
                    ? Center(child: Text('Tidak ada film'))
                    : ListView.builder(
                        itemCount: _filteredMovies.length,
                        itemBuilder: (context, index) {
                          return MovieCard(movie: _filteredMovies[index]);
                        },
                      ),
          ),
        ],
      ),
    );
  }
}