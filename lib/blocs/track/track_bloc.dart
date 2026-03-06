import 'package:flutter_bloc/flutter_bloc.dart';
import '../../models/track_model.dart';
import '../../services/track_repository.dart';
import 'track_event.dart';
import 'track_state.dart';

class TrackBloc extends Bloc<TrackEvent, TrackState> {
  final TrackRepository repository;

  TrackBloc({required this.repository}) : super(TrackInitial()) {
    queries = List.from(defaultQueries);
    on<FetchTracks>(_onFetchTracks);
    on<SearchTracks>(_onSearchTracks);
  }

  final List<String> defaultQueries = 'abcdefghijklmnopqrstuvwxyz0123456789'
      .split('');
  List<String> queries = [];
  int queryIndex = 0;
  int currentPage = 0;
  final int limit = 50;
  bool currentQueryHasMore = true;

  final List<TrackModel> _tracks = [];

  Future<void> _onFetchTracks(
    FetchTracks event,
    Emitter<TrackState> emit,
  ) async {
    if (!currentQueryHasMore || queryIndex >= queries.length) return;
    final query = queries[queryIndex];
    if (_tracks.isEmpty) emit(TrackLoading());
    try {
      final newTracks = await repository.getTracks(
        query: query,
        page: currentPage,
        limit: limit,
      );
      if (newTracks.isEmpty && _tracks.isEmpty) {
        emit(TrackLoaded([], hasMore: false));
        return;
      }
      _tracks.addAll(newTracks);
      currentPage++;
      if (newTracks.length < limit) currentQueryHasMore = false;
      final allQueriesDone =
          queryIndex >= queries.length - 1 && !currentQueryHasMore;
      emit(TrackLoaded(List.from(_tracks), hasMore: !allQueriesDone));
      if (!currentQueryHasMore) {
        queryIndex++;
        currentPage = 0;
        currentQueryHasMore = true;
      }
    } catch (e) {
      emit(TrackError('Failed to fetch tracks: $e'));
    }
  }

  Future<void> _onSearchTracks(
    SearchTracks event,
    Emitter<TrackState> emit,
  ) async {
    final query = event.query.trim().toLowerCase(); 
    if (query.isEmpty) {
      _tracks.clear();
      queries = List.from(defaultQueries);
      queryIndex = 0;
      currentPage = 0;
      currentQueryHasMore = true;
      add(FetchTracks());
      return;
    }
    emit(TrackLoading());
    try {
      final filtered = _tracks
          .where((t) => t.title.toLowerCase().contains(query))
          .toList();

      if (filtered.isEmpty) {
        final firstCharTracks = await repository.getTracks(
          query: query[0],
          page: 0,
          limit: 50,
        );
        final filteredFromApi = firstCharTracks.where((t) => t.title.toLowerCase().contains(query)) .toList();
        _tracks.clear();
        _tracks.addAll(filteredFromApi);
      } else {
        _tracks.clear();
        _tracks.addAll(filtered);
      }
      emit(
        TrackLoaded(List.from(_tracks), hasMore: false),
      ); // no pagination here
    } catch (e) {
      emit(TrackError('Failed to search tracks: $e'));
    }
  }

  Map<String, List<TrackModel>> get groupedTracks {
    final Map<String, List<TrackModel>> map = {};
    for (var track in _tracks) {
      final key = track.title.isNotEmpty ? track.title[0].toUpperCase() : '#';
      map.putIfAbsent(key, () => []);
      map[key]!.add(track);
    }
    return map;
  }
}
