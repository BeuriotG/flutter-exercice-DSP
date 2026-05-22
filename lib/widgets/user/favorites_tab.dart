import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:new_app/models/programme.dart';
import 'package:new_app/models/programme_artists.dart';
import 'package:new_app/providers/favorites_provider.dart';
import 'package:new_app/services/programme_api.dart';
import 'package:new_app/theme/app_colors.dart';
import 'package:provider/provider.dart';

class FavoritesTab extends StatelessWidget {
  const FavoritesTab({super.key});

  @override
  Widget build(BuildContext context) {
    final favoritesProvider = context.watch<FavoritesProvider>();

    if (favoritesProvider.favoriteIds.isEmpty) {
      return const Center(
        child: Text(
          "Vous n'avez pas encore de favoris.",
          style: TextStyle(color: Colors.white70, fontSize: 16),
        ),
      );
    }

    return FutureBuilder<List<Programme>>(
      future: ProgrammeApi().getAll(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError || !snapshot.hasData) {
          return const Center(
            child: Text(
              'Erreur de chargement',
              style: TextStyle(color: Colors.white70),
            ),
          );
        }

        final allArtists = snapshot.requireData.expand<ProgrammeArtists>(
          (p) => (p.programmeArtists ?? []).cast<ProgrammeArtists>(),
        );

        final favoriteArtists = allArtists
            .where((a) => favoritesProvider.favoriteIds.contains(a.id))
            .toList();

        if (favoriteArtists.isEmpty) {
          return const Center(
            child: Text(
              "Vous n'avez pas encore de favoris.",
              style: TextStyle(color: Colors.white70, fontSize: 16),
            ),
          );
        }

        return ListView.separated(
          padding: const EdgeInsets.all(10),
          itemCount: favoriteArtists.length,
          separatorBuilder: (_, __) => const SizedBox(height: 8),
          itemBuilder: (context, index) {
            final artist = favoriteArtists[index];
            return _FavoriteCard(
              artistName: artist.artistName ?? '',
              day: artist.day ?? '',
              timeStart: artist.timeStart ?? '',
              timeEnd: artist.timeEnd ?? '',
              onRemove: () => favoritesProvider.remove(artist.id!),
            );
          },
        );
      },
    );
  }
}

class _FavoriteCard extends StatelessWidget {
  final String artistName;
  final String day;
  final String timeStart;
  final String timeEnd;
  final VoidCallback onRemove;

  const _FavoriteCard({
    required this.artistName,
    required this.day,
    required this.timeStart,
    required this.timeEnd,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    String formattedDate;
    try {
      formattedDate = DateFormat(
        'EEEE d MMMM',
        'fr_FR',
      ).format(DateTime.parse(day));
    } catch (_) {
      formattedDate = day;
    }

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  artistName,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 4),
                Text(formattedDate),
                const SizedBox(height: 2),
                Text('$timeStart → $timeEnd'),
              ],
            ),
          ),
          IconButton(
            onPressed: onRemove,
            icon: const Icon(Icons.delete_outline),
            color: AppColors.primary,
          ),
        ],
      ),
    );
  }
}
