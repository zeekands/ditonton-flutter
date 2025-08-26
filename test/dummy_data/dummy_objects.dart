import 'package:ditonton/data/models/movie/movie_table.dart';
import 'package:ditonton/data/models/tvseries/tv_series_table.dart';
import 'package:ditonton/domain/entities/genre.dart';
import 'package:ditonton/domain/entities/movie.dart';
import 'package:ditonton/domain/entities/movie_detail.dart';
import 'package:ditonton/domain/entities/tv_series.dart';
import 'package:ditonton/domain/entities/tv_series_detail.dart';

final testMovie = Movie(
  adult: false,
  backdropPath: '/muth4OYamXf41G2evdrLEg8d3om.jpg',
  genreIds: [14, 28],
  id: 557,
  originalTitle: 'Spider-Man',
  overview:
      'After being bitten by a genetically altered spider, nerdy high school student Peter Parker is endowed with amazing powers to become the Amazing superhero known as Spider-Man.',
  popularity: 60.441,
  posterPath: '/rweIrveL43TaxUN0akQEaAXL6x0.jpg',
  releaseDate: '2002-05-01',
  title: 'Spider-Man',
  video: false,
  voteAverage: 7.2,
  voteCount: 13507,
);

final testMovieList = [testMovie];

final testMovieDetail = MovieDetail(
  adult: false,
  backdropPath: 'backdropPath',
  genres: [Genre(id: 1, name: 'Action')],
  id: 1,
  originalTitle: 'originalTitle',
  overview: 'overview',
  posterPath: 'posterPath',
  releaseDate: 'releaseDate',
  runtime: 120,
  title: 'title',
  voteAverage: 1,
  voteCount: 1,
);

final testWatchlistMovie = Movie.watchlist(
  id: 1,
  title: 'title',
  posterPath: 'posterPath',
  overview: 'overview',
);

final testMovieTable = MovieTable(
  id: 1,
  title: 'title',
  posterPath: 'posterPath',
  overview: 'overview',
);

final testMovieMap = {
  'id': 1,
  'overview': 'overview',
  'posterPath': 'posterPath',
  'title': 'title',
};

final testTvSeries = TvSeries(
  backdropPath: '/rQGBwzX9ZqH1Fz82L5N68b693W.jpg',
  id: 456,
  name: 'Stranger Things',
  originalName: 'Stranger Things',
  overview:
      'When a young boy vanishes, a small town uncovers a mystery involving secret experiments, terrifying supernatural forces, and one strange little girl.',
  popularity: 123.456,
  posterPath: '/49WJfeN0moxb9IPfGn8AIqD9TD.jpg',
  firstAirDate: '2016-07-15',
  voteAverage: 8.6,
  voteCount: 12345,
  genres: [1],
  episodeRunTime: [60],
  numberOfEpisodes: 34,
  numberOfSeasons: 4,
);

final testTvSeriesList = [testTvSeries];

final testTvSeriesDetail = TvSeriesDetail(
  backdropPath: '/rQGBwzX9ZqH1Fz82L5N68b693W.jpg',
  genres: [Genre(id: 18, name: 'Drama')],
  id: 456,
  name: 'Stranger Things',
  originalName: 'Stranger Things',
  overview:
      'When a young boy vanishes, a small town uncovers a mystery involving secret experiments, terrifying supernatural forces, and one strange little girl.',
  posterPath: '/49WJfeN0moxb9IPfGn8AIqD9TD.jpg',
  firstAirDate: '2016-07-15',
  episodeRunTime: [60],
  numberOfEpisodes: 34,
  numberOfSeasons: 4,
  voteAverage: 8.6,
  voteCount: 12345,
);

final testWatchlistTvSeries = TvSeries.watchlist(
  id: 1,
  name: 'Test Series',
  posterPath: 'posterPath',
  overview: 'overview',
);

final testTvSeriesTable = TvSeriesTable(
  id: 1,
  name: 'Test Series',
  posterPath: 'posterPath',
  overview: 'overview',
);

final testTvSeriesMap = {
  'id': 1,
  'overview': 'overview',
  'posterPath': 'posterPath',
  'name': 'Test Series',
};
