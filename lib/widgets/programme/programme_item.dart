import 'package:flutter/material.dart';
import 'package:new_app/models/programme_artists.dart';
import 'package:new_app/providers/favorites_provider.dart';
import 'package:new_app/theme/app_colors.dart';
import 'package:provider/provider.dart';

class ProgrammeItem extends StatelessWidget {
  final ProgrammeArtists programmeArtists;

  const ProgrammeItem({super.key, required this.programmeArtists});

  @override
  Widget build(BuildContext context) {
    final favoritesProvider = context.watch<FavoritesProvider>();
    final isFavorite = favoritesProvider.isFavorite(programmeArtists.id!);

    return Container(
      padding: EdgeInsets.all(10),

      color: Colors.white,
      child: Row(
        spacing: 5,
        children: [
          CircleAvatar(
            radius: 30,
            backgroundImage: NetworkImage(
              'http://127.0.0.1:3000/images/artists/${programmeArtists.artistPoster}',
            ),
          ),
          SizedBox(
            width: MediaQuery.of(context).size.width - 160,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(programmeArtists.artistName!),
                Text('${programmeArtists.day} - ${programmeArtists.timeStart}'),
                Text(programmeArtists.stage!),
              ],
            ),
          ),
          IconButton.filled(
            onPressed: () => favoritesProvider.toggle(programmeArtists.id!),
            icon: isFavorite
                ? Icon(Icons.favorite)
                : Icon(Icons.favorite_outline),
            color: Colors.white,
            style: ButtonStyle(
              backgroundColor: isFavorite
                  ? WidgetStatePropertyAll(AppColors.primary)
                  : WidgetStatePropertyAll(AppColors.secondary),
            ),
          ),
        ],
      ),
    );
  }
}
