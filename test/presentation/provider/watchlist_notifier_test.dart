import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/entities/content.dart';
import 'package:ditonton/domain/usecases/movie/get_watchlist_movies.dart';
import 'package:ditonton/domain/usecases/tv_series/get_watchlist_tv_series.dart';
import 'package:ditonton/presentation/provider/watchlist_notifier.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import '../../dummy_data/dummy_objects.dart';
import 'watchlist_notifier_test.mocks.dart';

@GenerateMocks([GetWatchlistMovies, GetWatchlistTvSeries])
void main() {
  late WatchlistNotifier provider;
  late MockGetWatchlistMovies mockGetWatchlistMovies;
  late MockGetWatchlistTvSeries mockGetWatchlistTvSeries;

  setUp(() {
    mockGetWatchlistMovies = MockGetWatchlistMovies();
    mockGetWatchlistTvSeries = MockGetWatchlistTvSeries();
    provider = WatchlistNotifier(
      getWatchlistMovies: mockGetWatchlistMovies,
      getWatchlistTvSeries: mockGetWatchlistTvSeries,
    );
  });

  final tWatchlistMovies = [testWatchlistMovie];
  final tWatchlistTvSeries = [testWatchlistTvSeries];
  final tCombinedWatchlist = [testWatchlistMovie, testWatchlistTvSeries];

  test('should change state to loading when fetch is called', () async {
    when(mockGetWatchlistMovies.execute())
        .thenAnswer((_) async => Right(tWatchlistMovies));
    when(mockGetWatchlistTvSeries.execute())
        .thenAnswer((_) async => Right(tWatchlistTvSeries));
    provider.fetchWatchlist();
    expect(provider.watchlistState, RequestState.Loading);
  });

  test('should change state to loaded when data is fetched successfully',
      () async {
    when(mockGetWatchlistMovies.execute())
        .thenAnswer((_) async => Right(tWatchlistMovies));
    when(mockGetWatchlistTvSeries.execute())
        .thenAnswer((_) async => Right(tWatchlistTvSeries));
    await provider.fetchWatchlist();
    expect(provider.watchlistState, RequestState.Loaded);
    expect(provider.watchlist, tCombinedWatchlist);
  });

  test('should change state to error when data fetching fails', () async {
    when(mockGetWatchlistMovies.execute())
        .thenAnswer((_) async => Left(ServerFailure('Server Failure')));
    when(mockGetWatchlistTvSeries.execute())
        .thenAnswer((_) async => Right(tWatchlistTvSeries));
    await provider.fetchWatchlist();
    expect(provider.watchlistState, RequestState.Error);
    expect(provider.message, 'Server Failure');
  });
}
