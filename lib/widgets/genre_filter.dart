import 'package:flutter/material.dart';

class GenreFilter extends StatelessWidget {
  final List<String> genres;
  final String? selectedGenre;
  final Function(String?) onGenreSelected;

  const GenreFilter({
    Key? key,
    required this.genres,
    required this.selectedGenre,
    required this.onGenreSelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Text(
            'Filter:',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          SizedBox(width: 8),
          Expanded(
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _buildGenreChip('All Genre', null),
                ...genres.map((genre) => _buildGenreChip(genre, genre)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGenreChip(String label, String? value) {
    final isSelected = selectedGenre == value;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4),
      child: ChoiceChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (selected) {
          onGenreSelected(selected ? value : null);
        },
        selectedColor: Colors.blue,
        labelStyle: TextStyle(
          color: isSelected ? Colors.white : Colors.black,
        ),
      ),
    );
  }
}