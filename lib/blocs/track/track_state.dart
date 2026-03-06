import 'package:equatable/equatable.dart';
import '../../models/track_model.dart';

abstract class TrackState extends Equatable {
  const TrackState();

  @override
  List<Object?> get props => [];
}

class TrackInitial extends TrackState {}

class TrackLoading extends TrackState {}

class TrackLoaded extends TrackState {
  final List<TrackModel> tracks;
  final bool hasMore;

  const TrackLoaded(this.tracks, {required this.hasMore});

  @override
  List<Object?> get props => [tracks, hasMore];
}

class TrackError extends TrackState {
  final String message;
  const TrackError(this.message);

  @override
  List<Object?> get props => [message];
}
