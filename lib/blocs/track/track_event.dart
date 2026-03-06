import 'package:equatable/equatable.dart';

abstract class TrackEvent extends Equatable {
  const TrackEvent();

  @override
  List<Object?> get props => [];
}

class FetchTracks extends TrackEvent {}

class SearchTracks extends TrackEvent {
  final String query;
  const SearchTracks(this.query);

  @override
  List<Object?> get props => [query];
}