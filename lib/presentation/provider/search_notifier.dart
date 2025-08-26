import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/entities/content.dart';
import 'package:ditonton/domain/usecases/movie/search_movies.dart';
import 'package:ditonton/domain/usecases/tv_series/search_tv_series.dart';
import 'package:flutter/material.dart';

class SearchNotifier extends ChangeNotifier {
  final SearchMovies searchMovies;
  final SearchTvSeries searchTvSeries;

  SearchNotifier({
    required this.searchMovies,
    required this.searchTvSeries,
  });

  RequestState _state = RequestState.Empty;
  RequestState get state => _state;

  List<Content> _searchResult = [];
  List<Content> get searchResult => _searchResult;

  String _message = '';
  String get message => _message;

  Future<void> fetchSearchCombined(String query) async {
    _state = RequestState.Loading;
    notifyListeners();

    final movieResult = searchMovies.execute(query);
    final tvSeriesResult = searchTvSeries.execute(query);

    final results = await Future.wait([movieResult, tvSeriesResult]);

    results.first.fold(
      (failure) {
        _message = failure.message;
        _state = RequestState.Error;
      },
      (movies) {
        results.last.fold(
          (failure) {
            _message = failure.message;
            _state = RequestState.Error;
          },
          (tvSeries) {
            _searchResult = [...movies as List<Content>, ...tvSeries as List<Content>];
            _state = RequestState.Loaded;
          },
        );
      },
    );

    notifyListeners();
  }
}
