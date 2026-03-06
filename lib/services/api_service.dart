import 'package:music_library_app/networks/networks.dart';

import '../models/track_model.dart';

class ApiService {
  Future<List<TrackModel>> fetchTracks({
    required String query,
    int index = 0,
    int limit = 50,
  }) async {
    try {
      final data = await NetworkUtils.get(
        'tracks',
        queryParams: {
          'q': query,
          'index': index.toString(),
          'limit': limit.toString(),
        },
      );

      final tracks = data['tracks'] as List;
      return tracks.map((e) => TrackModel.fromJson(e)).toList();
    } catch (e) {
      rethrow;
    }
  }
}
