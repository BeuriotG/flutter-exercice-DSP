import 'package:new_app/models/programme_artists.dart';

class Programme {
  String? day;
  List? programmeArtists;

  Programme({required this.day, required this.programmeArtists});

  factory Programme.fromJson(Map<String, dynamic> json) {
    return Programme(
      day: json['day'],
      programmeArtists: (json['programmeArtists'] as List)
          .map((e) => ProgrammeArtists.fromJson(e))
          .toList(),
    );
  }
}
