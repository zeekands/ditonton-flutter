import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/entities/content.dart';
import 'package:ditonton/domain/usecases/movie/search_movies.dart';
import 'package:ditonton/domain/usecases/tv_series/search_tv_series.dart';
import 'package:ditonton/presentation/provider/search_notifier.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import '../../dummy_data/dummy_objects.dart';
import 'search_notifier_test.mocks.dart';

@GenerateMocks([SearchMovies, SearchTvSeries])
void main() {
  late SearchNotifier provider;
  late MockSearchMovies mockSearchMovies;
  late MockSearchTvSeries mockSearchTvSeries;

  setUp(() {
    mockSearchMovies = MockSearchMovies();
    mockSearchTvSeries = MockSearchTvSeries();
    provider = SearchNotifier(
      searchMovies: mockSearchMovies,
      searchTvSeries: mockSearchTvSeries,
    );
  });

  final tQuery = 'spiderman';
  final tContentList = <Content>[testMovie, testTvSeries];

  test('should change state to loading when fetch is called', () async {
    when(mockSearchMovies.execute(tQuery))
        .thenAnswer((_) async => Right(testMovieList));
    when(mockSearchTvSeries.execute(tQuery))
        .thenAnswer((_) async => Right(testTvSeriesList));
    provider.fetchSearchCombined(tQuery);
    expect(provider.state, RequestState.Loading);
  });

  test('should change state to loaded when data is fetched successfully',
      () async {
    when(mockSearchMovies.execute(tQuery))
        .thenAnswer((_) async => Right(testMovieList));
    when(mockSearchTvSeries.execute(tQuery))
        .thenAnswer((_) async => Right(testTvSeriesList));
    await provider.fetchSearchCombined(tQuery);
    expect(provider.state, RequestState.Loaded);
    expect(provider.searchResult, tContentList);
  });

  test('should change state to error when data fetching fails', () async {
    when(mockSearchMovies.execute(tQuery))
        .thenAnswer((_) async => Left(ServerFailure('Server Failure')));
    when(mockSearchTvSeries.execute(tQuery))
        .thenAnswer((_) async => Right(testTvSeriesList));
    await provider.fetchSearchCombined(tQuery);
    expect(provider.state, RequestState.Error);
    expect(provider.message, 'Server Failure');
  });
}
