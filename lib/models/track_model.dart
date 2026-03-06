class TrackModel {
  final int id;
  final String title;
  final String artist;
  final String albumCover;
  final String preview;

  TrackModel({
    required this.id,
    required this.title,
    required this.artist,
    required this.albumCover,
    required this.preview,
  });

  factory TrackModel.fromJson(Map<String, dynamic> json) {
    return TrackModel(
      id: json['id'],
      title: json['title'],
      artist: json['artist']['name'],
      albumCover: json['album']['cover_medium'],
      preview: json['preview'],
    );
  }
}