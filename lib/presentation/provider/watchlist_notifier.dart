import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/entities/content.dart';
import 'package:ditonton/domain/usecases/movie/get_watchlist_movies.dart';
import 'package:ditonton/domain/usecases/tv_series/get_watchlist_tv_series.dart';
import 'package:flutter/foundation.dart';

class WatchlistNotifier extends ChangeNotifier {
  final GetWatchlistMovies getWatchlistMovies;
  final GetWatchlistTvSeries getWatchlistTvSeries;

  WatchlistNotifier({
    required this.getWatchlistMovies,
    required this.getWatchlistTvSeries,
  });

  var _watchlist = <Content>[];
  List<Content> get watchlist => _watchlist;

  var _watchlistState = RequestState.Empty;
  RequestState get watchlistState => _watchlistState;

  String _message = '';
  String get message => _message;

  Future<void> fetchWatchlist() async {
    _watchlistState = RequestState.Loading;
    notifyListeners();

    final movieResult = getWatchlistMovies.execute();
    final tvSeriesResult = getWatchlistTvSeries.execute();

    final results = await Future.wait([movieResult, tvSeriesResult]);

    results.first.fold(
      (failure) {
        _watchlistState = RequestState.Error;
        _message = failure.message;
      },
      (movies) {
        results.last.fold(
          (failure) {
            _watchlistState = RequestState.Error;
            _message = failure.message;
          },
          (tvSeries) {
            _watchlist = [
              ...movies as List<Content>,
              ...tvSeries as List<Content>
            ];
            _watchlistState = RequestState.Loaded;
          },
        );
      },
    );
    notifyListeners();
  }
}
