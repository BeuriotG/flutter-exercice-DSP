import 'package:flutter/material.dart';
import 'package:new_app/models/artist.dart';
import 'package:new_app/services/artists_api.dart';
import 'package:new_app/widgets/home/artists_list_item.dart';

class ArtistsList extends StatelessWidget {
  const ArtistsList({super.key});
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Artist>>(
      future: ArtistsApi().getAll(),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          List data = snapshot.requireData;
          return SizedBox(
            height: 180,
            child: ListView.builder(
              itemCount: data.length,
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return ArtistsListItem(artist: data[index]);
              },
            ),
          );
        } else {
          return Center(child: CircularProgressIndicator());
        }
      },
    );
  }
}
