class PlaylistItem {
  const PlaylistItem({
    required this.id,
    required this.title,
    required this.songCount,
    this.subtitle,
    this.imageUrl,
  });

  final String id;
  final String title;
  final int songCount;
  final String? subtitle;
  final String? imageUrl;

  factory PlaylistItem.fromMap(Map<String, dynamic> map) {
    return PlaylistItem(
      id: map['id'] as String,
      title: map['title'] as String,
      songCount: map['songCount'] as int,
      subtitle: map['subtitle'] as String?,
      imageUrl: map['imageUrl'] as String?,
    );
  }
}

class SongItem {
  const SongItem({
    required this.id,
    required this.title,
    required this.artist,
    required this.duration,
    this.imageUrl,
  });

  final String id;
  final String title;
  final String artist;
  final String duration;
  final String? imageUrl;

  factory SongItem.fromMap(Map<String, dynamic> map) {
    return SongItem(
      id: map['id'] as String,
      title: map['title'] as String,
      artist: map['artist'] as String,
      duration: map['duration'] as String,
      imageUrl: map['imageUrl'] as String?,
    );
  }
}

class ArtistItem {
  const ArtistItem({
    required this.id,
    required this.name,
    this.imageUrl,
  });

  final String id;
  final String name;
  final String? imageUrl;

  factory ArtistItem.fromMap(Map<String, dynamic> map) {
    return ArtistItem(
      id: map['id'] as String,
      name: map['name'] as String,
      imageUrl: map['imageUrl'] as String?,
    );
  }
}

class HomeFeed {
  const HomeFeed({
    required this.userName,
    required this.playlists,
    required this.recentlyPlayed,
    required this.topPicks,
    required this.upcomingArtists,
  });

  final String userName;
  final List<PlaylistItem> playlists;
  final List<SongItem> recentlyPlayed;
  final List<PlaylistItem> topPicks;
  final List<ArtistItem> upcomingArtists;
}
