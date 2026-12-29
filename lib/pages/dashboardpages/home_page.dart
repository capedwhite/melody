import 'package:material_ui/material_ui.dart';
import 'package:melody/data/home_repository.dart';
import 'package:melody/models/home_feed.dart';
import 'package:melody/theme/app_colors.dart';
import 'package:melody/widgets/cover_placeholder.dart';
import 'package:melody/widgets/melody_logo.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _repository = HomeRepository();
  late final Future<HomeFeed> _feedFuture;

  @override
  void initState() {
    super.initState();
    _feedFuture = _repository.fetchHomeFeed();
  }

  String get _greeting {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning,';
    if (hour < 17) return 'Good afternoon,';
    return 'Good evening,';
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: FutureBuilder<HomeFeed>(
        future: _feedFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.accent),
            );
          }
          if (snapshot.hasError || snapshot.data == null) {
            return const Center(
              child: Text(
                'Could not load home.',
                style: TextStyle(color: AppColors.subtitle),
              ),
            );
          }
          return _HomeContent(
            feed: snapshot.data!,
            greeting: _greeting,
          );
        },
      ),
    );
  }
}

class _HomeContent extends StatelessWidget {
  const _HomeContent({
    required this.feed,
    required this.greeting,
  });

  final HomeFeed feed;
  final String greeting;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _HomeHeader(),
          const SizedBox(height: 22),
          Text(
            greeting,
            style: const TextStyle(
              color: AppColors.hint,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${feed.userName} ☀',
            style: const TextStyle(
              color: AppColors.title,
              fontSize: 28,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 4),

          const SizedBox(height: 18),
          const _HomeSearchField(),
          const SizedBox(height: 14),

          const SizedBox(height: 26),
          _SectionHeader(
            title: 'Your Playlists',
            actionLabel: 'View more',
            onAction: () {},
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 168,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: feed.playlists.length,
              separatorBuilder: (_, _) => const SizedBox(width: 14),
              itemBuilder: (context, index) {
                return _PlaylistCard(playlist: feed.playlists[index]);
              },
            ),
          ),
          const SizedBox(height: 26),
          _SectionHeader(
            title: 'Recently Played',
            actionLabel: 'See all',
            showChevron: true,
            onAction: () {},
          ),
          const SizedBox(height: 8),
          ...feed.recentlyPlayed.map(_RecentlyPlayedTile.new),
          const SizedBox(height: 18),
          _SectionHeader(
            title: 'Top Picks for You',
            actionLabel: 'View more',
            onAction: () {},
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 196,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: feed.topPicks.length,
              separatorBuilder: (_, _) => const SizedBox(width: 14),
              itemBuilder: (context, index) {
                return _TopPickCard(pick: feed.topPicks[index]);
              },
            ),
          ),
          const SizedBox(height: 26),
          _SectionHeader(
            title: 'Upcoming Artists',
            actionLabel: 'View more',
            onAction: () {},
          ),
          const SizedBox(height: 4),
          const Text(
            'Hidden gems, similar to what you love.',
            style: TextStyle(
              color: AppColors.hint,
              fontSize: 12,
              fontWeight: FontWeight.w400,
            ),
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 108,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: feed.upcomingArtists.length,
              separatorBuilder: (_, _) => const SizedBox(width: 16),
              itemBuilder: (context, index) {
                return _ArtistAvatar(artist: feed.upcomingArtists[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _HomeHeader extends StatelessWidget {
  const _HomeHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const MelodyLogo(
          color: AppColors.accent,
          height: 22,
        ),
        const SizedBox(width: 6),

        const Spacer(),
        IconButton(
          onPressed: () {},
          icon: const Icon(
            Icons.notifications_none_rounded,
            color: AppColors.title,
          ),
        ),
        Container(
          width: 36,
          height: 36,
          decoration: const BoxDecoration(
            color: AppColors.accent,
            shape: BoxShape.circle,
          ),
          clipBehavior: Clip.antiAlias,
          // Replace this empty profile slot with the user image.
        ),
      ],
    );
  }
}

class _HomeSearchField extends StatelessWidget {
  const _HomeSearchField();

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        hintText: 'Search songs, artists, albums, playlists...',
        prefixIcon: const Icon(Icons.search, size: 22),
        filled: true,
        fillColor: AppColors.card,
        contentPadding: const EdgeInsets.symmetric(vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(28),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(28),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(28),
          borderSide: const BorderSide(color: AppColors.accent, width: 1.2),
        ),
      ),
    );
  }
}


class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    required this.actionLabel,
    required this.onAction,
    this.showChevron = false,
  });

  final String title;
  final String actionLabel;
  final VoidCallback onAction;
  final bool showChevron;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          title,
          style: const TextStyle(
            color: AppColors.title,
            fontSize: 20,
            fontWeight: FontWeight.w800,
          ),
        ),
        const Spacer(),
        GestureDetector(
          onTap: onAction,
          child: Row(
            children: [
              Text(
                actionLabel,
                style: const TextStyle(
                  color: AppColors.link,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (showChevron)
                const Icon(
                  Icons.chevron_right,
                  size: 18,
                  color: AppColors.link,
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _PlaylistCard extends StatelessWidget {
  const _PlaylistCard({required this.playlist});

  final PlaylistItem playlist;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 112,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Replace this playlist cover with the real image.
          const CoverPlaceholder(width: 112, height: 112),
          const SizedBox(height: 8),
          Text(
            playlist.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: AppColors.title,
              fontSize: 13,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 2),
          Row(
            children: [
              Expanded(
                child: Text(
                  '${playlist.songCount} songs',
                  style: const TextStyle(
                    color: AppColors.hint,
                    fontSize: 11,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              Container(
                width: 18,
                height: 18,
                decoration: const BoxDecoration(
                  color: AppColors.accent,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.play_arrow,
                  size: 12,
                  color: AppColors.title,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RecentlyPlayedTile extends StatelessWidget {
  const _RecentlyPlayedTile(this.song);

  final SongItem song;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          // Replace this song thumbnail with the real image.
          const CoverPlaceholder(
            width: 48,
            height: 48,
            borderRadius: 8,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  song.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.title,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  song.artist,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.hint,
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          Text(
            song.duration,
            style: const TextStyle(
              color: AppColors.hint,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
          IconButton(
            onPressed: () {},
            visualDensity: VisualDensity.compact,
            icon: const Icon(
              Icons.more_horiz,
              color: AppColors.hint,
            ),
          ),
        ],
      ),
    );
  }
}

class _TopPickCard extends StatelessWidget {
  const _TopPickCard({required this.pick});

  final PlaylistItem pick;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 132,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Replace this top-pick cover with the real image.
          const CoverPlaceholder(width: 132, height: 132),
          const SizedBox(height: 8),
          Text(
            pick.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: AppColors.title,
              fontSize: 13,
              fontWeight: FontWeight.w700,
            ),
          ),
          if (pick.subtitle != null) ...[
            const SizedBox(height: 2),
            Text(
              pick.subtitle!,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: AppColors.hint,
                fontSize: 11,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
          Text(
            '${pick.songCount} songs',
            style: const TextStyle(
              color: AppColors.hint,
              fontSize: 11,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}

class _ArtistAvatar extends StatelessWidget {
  const _ArtistAvatar({required this.artist});

  final ArtistItem artist;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 76,
      child: Column(
        children: [
          // Replace this artist photo with the real image.
          const CoverPlaceholder(
            width: 72,
            height: 72,
            circle: true,
          ),
          const SizedBox(height: 8),
          Text(
            artist.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColors.title,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
