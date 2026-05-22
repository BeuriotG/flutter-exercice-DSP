import 'package:flutter/material.dart';
import 'package:new_app/models/programme_artists.dart';
import 'package:new_app/theme/app_colors.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProgrammeItem extends StatefulWidget {
  final ProgrammeArtists programmeArtists;

  const ProgrammeItem({super.key, required this.programmeArtists});
  @override
  State<ProgrammeItem> createState() => _ProgrammeItemState();
}

class _ProgrammeItemState extends State<ProgrammeItem> {
  bool _isFavorite = false;

  @override
  void initState() {
    super.initState();
    _checkFavoriteStatus();
  }

  void _checkFavoriteStatus() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String>? favorites = prefs.getStringList('favorites');
    if (favorites != null && favorites.contains(widget.programmeArtists.id)) {
      setState(() {
        _isFavorite = true;
      });
    }
  }

  void _handleFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> favorites = prefs.getStringList('favorites') ?? [];

    if (favorites.contains(widget.programmeArtists.id)) {
      favorites.remove(widget.programmeArtists.id!);
    } else {
      favorites.add(widget.programmeArtists.id!);
    }

    await prefs.setStringList('favorites', favorites);

    setState(() {
      _isFavorite = !_isFavorite;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),

      color: Colors.white,
      child: Row(
        spacing: 5,
        children: [
          CircleAvatar(
            radius: 30,
            backgroundImage: NetworkImage(
              'http://127.0.0.1:3000/images/artists/${widget.programmeArtists.artistPoster}',
            ),
          ),
          SizedBox(
            width: MediaQuery.of(context).size.width - 150,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(widget.programmeArtists.artistName!),
                Text(
                  '${widget.programmeArtists.day} - ${widget.programmeArtists.timeStart}',
                ),
                Text(widget.programmeArtists.stage!),
              ],
            ),
          ),
          IconButton.filled(
            onPressed: _handleFavorites,
            icon: _isFavorite
                ? Icon(Icons.favorite)
                : Icon(Icons.favorite_outline),
            color: Colors.white,
            style: ButtonStyle(
              backgroundColor: _isFavorite
                  ? WidgetStatePropertyAll(AppColors.primary)
                  : WidgetStatePropertyAll(AppColors.secondary),
            ),
          ),
        ],
      ),
    );
  }
}
