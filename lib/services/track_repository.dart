import '../models/track_model.dart';
import 'api_service.dart';

class TrackRepository {
  final ApiService apiService = ApiService();

  Future<List<TrackModel>> getTracks({
    required String query,
    required int page,
    int limit = 50,
  }) async {
    final index = page * limit; 
    return apiService.fetchTracks(query: query, index: index, limit: limit);
  }
}