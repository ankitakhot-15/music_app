import 'package:flutter/material.dart';
import '../../models/track_model.dart';

class TrackItemWidget extends StatelessWidget {
  final TrackModel track;

  const TrackItemWidget({required this.track});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Image.network(track.albumCover, width: 50, height: 50),
      title: Text(track.title),
      subtitle: Text(track.artist),
      onTap: () {
      },
    );
  }
}