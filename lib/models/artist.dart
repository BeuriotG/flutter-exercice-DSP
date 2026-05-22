import 'package:new_app/models/artist_programme.dart';

class Artist {
  String? id, name, slug, poster, video;
  List? musicTypes, description, countries, artistProgramme;

  Artist({
    required this.id,
    required this.name,
    required this.slug,
    required this.poster,
    required this.video,
    required this.musicTypes,
    required this.description,
    required this.countries,
    required this.artistProgramme,
  });

  factory Artist.fromJson(Map<String, dynamic> json) {
    return Artist(
      id: json['id'],
      name: json['name'],
      slug: json['slug'],
      poster: json['poster'],
      video: json['video'],
      musicTypes: json['musicTypes'],
      description: json['description'],
      countries: json['countries'],
      artistProgramme: (json['artistProgramme'] as List)
          .map((e) => ArtistProgramme.fromJson(e))
          .toList(),
    );
  }
}
