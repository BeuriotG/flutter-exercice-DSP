import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:new_app/models/artist.dart';
import 'package:new_app/widgets/shared/artist_bottom_sheet.dart';

class ArtistsListItem extends StatelessWidget {
  final Artist artist;

  const ArtistsListItem({super.key, required this.artist});
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          builder: (context) {
            return ArtistBottomSheet(artist: artist);
          },
        );
      },
      child: Container(
        width: 150,
        color: Colors.white,
        padding: EdgeInsets.all(10),
        margin: EdgeInsets.only(right: 10),
        child: Column(
          spacing: 5,
          children: [
            Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                image: DecorationImage(
                  image: NetworkImage(
                    "http://127.0.0.1:3000/images/artists/${artist.poster}",
                  ),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Text(
              artist.name!,
              style: Theme.of(context).textTheme.titleMedium!.copyWith(
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Row(
              children: [
                Icon(Icons.label_outline),
                Expanded(
                  child: Text(
                    artist.musicTypes![0],
                    style: TextStyle(overflow: TextOverflow.ellipsis),
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Icon(Icons.calendar_month_outlined),
                Expanded(
                  child: Text(
                    DateFormat(
                      'E d/MM',
                      'fr_FR',
                    ).format(DateTime.parse(artist.artistProgramme![0].day)),
                    style: TextStyle(overflow: TextOverflow.ellipsis),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
