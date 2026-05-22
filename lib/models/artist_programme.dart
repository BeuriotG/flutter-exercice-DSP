class ArtistProgramme {
  String? stage, stageSlug, day, timeStart, timeEnd;

  ArtistProgramme({
    required this.stage,
    required this.stageSlug,
    required this.day,
    required this.timeStart,
    required this.timeEnd,
  });

  factory ArtistProgramme.fromJson(Map<String, dynamic> json) {
    return ArtistProgramme(
      stage: json['stage'],
      stageSlug: json['stageSlug'],
      day: json['day'],
      timeStart: json['timeStart'],
      timeEnd: json['timeEnd'],
    );
  }
}
