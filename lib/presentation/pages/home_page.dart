import 'package:ditonton/common/constants.dart';
import 'package:ditonton/presentation/pages/about_page.dart';
import 'package:ditonton/presentation/pages/movie/home_movie_page.dart';
import 'package:ditonton/presentation/pages/search_page.dart';
import 'package:ditonton/presentation/pages/tv_series/tv_series_page.dart';
import 'package:ditonton/presentation/pages/watchlist_page.dart';
import 'package:ditonton/presentation/provider/page_notifier.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final PageController _pageController = PageController();

  final List<Widget> _widgetOptions = <Widget>[
    MovieContent(),
    TvSeriesContent(),
    WatchlistPage(),
    SearchPage(),
    AboutPage(),
  ];

  final List<String> _appBarTitles = const [
    'Movies',
    'TV Series',
    'Watchlist',
    'Search',
    'About',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Consumer<PageNotifier>(
          builder: (context, pageNotifier, child) {
            return Text(_appBarTitles[pageNotifier.selectedIndex]);
          },
        ),
      ),
      body: PageView(
        controller: _pageController,
        onPageChanged: (index) {
          Provider.of<PageNotifier>(context, listen: false).setIndex(index);
        },
        children: _widgetOptions,
      ),
      bottomNavigationBar: Consumer<PageNotifier>(
        builder: (context, pageNotifier, child) {
          return BottomNavigationBar(
            items: const <BottomNavigationBarItem>[
              BottomNavigationBarItem(
                icon: Icon(Icons.movie),
                label: 'Movies',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.tv),
                label: 'TV Series',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.star),
                label: 'Watchlist',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.search),
                label: 'Search',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.info_outline),
                label: 'About',
              ),
            ],
            currentIndex: pageNotifier.selectedIndex,
            selectedItemColor: kMikadoYellow,
            unselectedItemColor: Colors.white,
            backgroundColor: kRichBlack,
            type: BottomNavigationBarType.fixed,
            onTap: (index) {
              _pageController.jumpToPage(index);
              pageNotifier.setIndex(index);
            },
          );
        },
      ),
    );
  }
}
