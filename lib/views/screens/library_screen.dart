import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:sticky_headers/sticky_headers/widget.dart';
import '../../blocs/track/track_bloc.dart';
import '../../blocs/track/track_event.dart';
import '../../blocs/track/track_state.dart';
import '../../constants/app_strings.dart';
import '../../services/track_repository.dart';
import '../widgets/search_bar_widget.dart';
import '../widgets/track_item_widget.dart';

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  late final TrackBloc trackBloc;
  final ScrollController _scrollController = ScrollController();
  final TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    trackBloc = TrackBloc(repository: TrackRepository());
    trackBloc.add(FetchTracks());

    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
              _scrollController.position.maxScrollExtent - 200 &&
          trackBloc.state is TrackLoaded) {
        final state = trackBloc.state as TrackLoaded;
        if (state.hasMore) {
          trackBloc.add(FetchTracks());
        }
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    trackBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: trackBloc,
      child: Scaffold(
        appBar: AppBar(title: const Text(AppStrings.appTitle)),
        body: Column(
          children: [
            SearchBarWidget(
              hintText: 'Search Tracks',
              backgroundColor: Colors.white,
              controller: searchController,
              onChanged: (query) {
                trackBloc.add(SearchTracks(query));
              },
            ),
            Expanded(
              child: BlocBuilder<TrackBloc, TrackState>(
                builder: (context, state) {
                  if (state is TrackInitial || state is TrackLoading) {
                    return ListView.builder(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      itemCount: 10,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          child: Skeletonizer(
                            effect: ShimmerEffect(
                              duration: const Duration(milliseconds: 1000),
                              baseColor: Colors.grey.shade300,
                              highlightColor: Colors.grey.shade100,
                            ),
                            child: Container(
                              height: 70,
                              decoration: BoxDecoration(
                                color: Colors.grey.shade300,
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  } else if (state is TrackLoaded) {
                    if (state.tracks.isEmpty) {
                      return const Center(
                        child: Text(AppStrings.noTracksFound),
                      );
                    }
                    final grouped = trackBloc.groupedTracks;
                    final keys = grouped.keys.toList();
                    return ListView.builder(
                      controller: _scrollController,
                      itemCount: keys.length + (state.hasMore ? 1 : 0),
                      itemBuilder: (context, index) {
                        if (state.hasMore && index == keys.length) {
                          return const Padding(
                            padding: EdgeInsets.all(16),
                            child: Center(child: CircularProgressIndicator()),
                          );
                        }
                        final key = keys[index];
                        final tracks = grouped[key]!;
                        return StickyHeader(
                          header: Container(
                            height: 40,
                            color: Colors.grey.shade200,
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            alignment: Alignment.centerLeft,
                            child: Text(
                              key,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          content: Column(
                            children: tracks
                                .map((track) => TrackItemWidget(track: track))
                                .toList(),
                          ),
                        );
                      },
                    );
                  } else if (state is TrackError) {
                    return Center(child: Text(state.message));
                  }
                  return const SizedBox.shrink();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
