class ProgrammeArtists {
  String? id,
      artistId,
      artistName,
      artistSlug,
      artistPoster,
      stage,
      stageSlug,
      day,
      timeStart,
      timeEnd;

  ProgrammeArtists({
    required this.id,
    required this.artistId,
    required this.artistName,
    required this.artistSlug,
    required this.artistPoster,
    required this.stage,
    required this.stageSlug,
    required this.day,
    required this.timeStart,
    required this.timeEnd,
  });

  factory ProgrammeArtists.fromJson(Map<String, dynamic> json) {
    return ProgrammeArtists(
      id: json['id'],
      artistId: json['artistId'],
      artistName: json['artistName'],
      artistSlug: json['artistSlug'],
      artistPoster: json['artistPoster'],
      stage: json['stage'],
      stageSlug: json['stageSlug'],
      day: json['day'],
      timeStart: json['timeStart'],
      timeEnd: json['timeEnd'],
    );
  }
}
