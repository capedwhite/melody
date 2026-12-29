import 'package:melody/data/dummy/home_dummy_data.dart';
import 'package:melody/models/home_feed.dart';

class HomeRepository {
  /// Fetches the home feed.
  /// Today this reads dummy data. Later, replace the body with an API call
  /// and keep returning a [HomeFeed].
  Future<HomeFeed> fetchHomeFeed() async {
    await Future<void>.delayed(const Duration(milliseconds: 250));

    final playlists = (homeDummyData['playlists'] as List<dynamic>)
        .map((item) => PlaylistItem.fromMap(item as Map<String, dynamic>))
        .toList();
    final recentlyPlayed = (homeDummyData['recentlyPlayed'] as List<dynamic>)
        .map((item) => SongItem.fromMap(item as Map<String, dynamic>))
        .toList();
    final topPicks = (homeDummyData['topPicks'] as List<dynamic>)
        .map((item) => PlaylistItem.fromMap(item as Map<String, dynamic>))
        .toList();
    final upcomingArtists = (homeDummyData['upcomingArtists'] as List<dynamic>)
        .map((item) => ArtistItem.fromMap(item as Map<String, dynamic>))
        .toList();

    return HomeFeed(
      userName: homeDummyData['userName'] as String,
      playlists: playlists,
      recentlyPlayed: recentlyPlayed,
      topPicks: topPicks,
      upcomingArtists: upcomingArtists,
    );
  }
}
