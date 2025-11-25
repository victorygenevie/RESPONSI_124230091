import 'package:flutter/material.dart';
import 'package:movie_responsi/models/movie_model.dart';
import 'package:movie_responsi/services/local_database.dart';
import 'package:movie_responsi/widgets/movie_card.dart';

class FavoritePage extends StatefulWidget {
  @override
  _FavoritePageState createState() => _FavoritePageState();
}

class _FavoritePageState extends State<FavoritePage> {
  List<Movie> _favorites = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    final favorites = await LocalDatabase.getFavorites();
    setState(() {
      _favorites = favorites;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Favorit'),
        backgroundColor: Color(0xFF87CEEB),
      ),
      backgroundColor: Colors.white,
      body: _isLoading
          ? Center(child: CircularProgressIndicator())
          : _favorites.isEmpty
              ? Center(child: Text('Belum ada film favorit'))
              : ListView.builder(
                  itemCount: _favorites.length,
                  itemBuilder: (context, index) {
                    return MovieCard(
                      movie: _favorites[index],
                      onFavoriteChanged: _loadFavorites,
                    );
                  },
                ),
    );
  }
}