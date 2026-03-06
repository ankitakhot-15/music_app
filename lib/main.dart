import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:music_library_app/blocs/track/track_bloc.dart';
import 'package:music_library_app/blocs/track/track_event.dart';
import 'package:music_library_app/constants/app_strings.dart';
import 'package:music_library_app/utils/app_theme.dart';
import 'package:music_library_app/views/screens/library_screen.dart';
import 'package:music_library_app/services/track_repository.dart';

void main() {
  runApp(const MusicLibraryApp());
}

class MusicLibraryApp extends StatelessWidget {
  const MusicLibraryApp({super.key});

  @override
  Widget build(BuildContext context) {
    /// initalaization muti bloc here
    return MultiBlocProvider(
      providers: [
        BlocProvider<TrackBloc>(
          create: (_) =>
              TrackBloc(repository: TrackRepository())..add(FetchTracks()),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: AppStrings.appTitle,
        theme: AppTheme.lightTheme,
        home: const LibraryScreen(),
      ),
    );
  }
}
