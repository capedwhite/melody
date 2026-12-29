import 'package:material_ui/material_ui.dart';
import 'package:melody/data/dummy/home_dummy_data.dart';
import 'package:melody/theme/app_colors.dart';
import 'package:melody/widgets/cover_placeholder.dart';
import 'package:melody/widgets/melody_logo.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _bannerController = PageController(viewportFraction: 0.92);
  int _bannerIndex = 0;

  List<Map<String, dynamic>> get _moodMixes =>
      (homeDummyData['moodMixes'] as List<dynamic>).cast<Map<String, dynamic>>();

  List<Map<String, dynamic>> get _playlists =>
      (homeDummyData['playlists'] as List<dynamic>).cast<Map<String, dynamic>>();

  List<Map<String, dynamic>> get _recentlyPlayed =>
      (homeDummyData['recentlyPlayed'] as List<dynamic>)
          .cast<Map<String, dynamic>>();

  List<Map<String, dynamic>> get _topPicks =>
      (homeDummyData['topPicks'] as List<dynamic>).cast<Map<String, dynamic>>();

  List<Map<String, dynamic>> get _upcomingArtists =>
      (homeDummyData['upcomingArtists'] as List<dynamic>)
          .cast<Map<String, dynamic>>();

  @override
  void dispose() {
    _bannerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _HomeHeader(),
            const SizedBox(height: 18),
            const _HomeSearchField(),
            const SizedBox(height: 26),
            _SectionHeader(
              title: 'Made for You',
              actionLabel: 'View more',
              showSparkle: true,
              onAction: () {},
            ),
            const SizedBox(height: 14),
            SizedBox(
              height: 188,
              child: PageView.builder(
                controller: _bannerController,
                itemCount: _moodMixes.length,
                onPageChanged: (index) => setState(() => _bannerIndex = index),
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: _MoodMixBanner(mix: _moodMixes[index]),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (var i = 0; i < _moodMixes.length; i++)
                  Container(
                    width: i == _bannerIndex ? 16 : 7,
                    height: 7,
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    decoration: BoxDecoration(
                      color: i == _bannerIndex
                          ? AppColors.link
                          : AppColors.inactiveDot,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 26),
            _SectionHeader(
              title: 'Your Playlists',
              actionLabel: 'View more',
              onAction: () {},
            ),
            const SizedBox(height: 14),
            SizedBox(
              height: 196,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _playlists.length,
                separatorBuilder: (_, _) => const SizedBox(width: 14),
                itemBuilder: (context, index) {
                  return _PlaylistCard(playlist: _playlists[index]);
                },
              ),
            ),
            const SizedBox(height: 26),
            _SectionHeader(
              title: 'Recently Played',
              actionLabel: 'See all',
              onAction: () {},
            ),
            const SizedBox(height: 8),
            ..._recentlyPlayed.map(_RecentlyPlayedTile.new),
            const SizedBox(height: 18),
            _SectionHeader(
              title: 'Top Picks for You',
              actionLabel: 'View more',
              onAction: () {},
            ),
            const SizedBox(height: 14),
            SizedBox(
              height: 210,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _topPicks.length,
                separatorBuilder: (_, _) => const SizedBox(width: 14),
                itemBuilder: (context, index) {
                  return _TopPickCard(pick: _topPicks[index]);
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
                itemCount: _upcomingArtists.length,
                separatorBuilder: (_, _) => const SizedBox(width: 16),
                itemBuilder: (context, index) {
                  return _ArtistAvatar(artist: _upcomingArtists[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeHeader extends StatelessWidget {
  const _HomeHeader();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: Stack(
        alignment: Alignment.center,
        children: [
          const MelodyLogo(
            color: AppColors.accent,
            height: 28,
          ),
          Align(
            alignment: Alignment.centerRight,
            child: Container(
              width: 40,
              height: 40,
              decoration: const BoxDecoration(
                color: AppColors.accent,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.notifications_none_rounded,
                color: AppColors.title,
                size: 22,
              ),
            ),
          ),
        ],
      ),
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
          borderRadius: BorderRadius.circular(32),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(32),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(32),
          borderSide: const BorderSide(color: AppColors.link, width: 1.2),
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
    this.showSparkle = false,
  });

  final String title;
  final String actionLabel;
  final VoidCallback onAction;
  final bool showSparkle;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (showSparkle) ...[
          const Icon(Icons.auto_awesome, size: 18, color: AppColors.link),
          const SizedBox(width: 6),
        ],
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
              const Icon(
                Icons.arrow_forward,
                size: 16,
                color: AppColors.link,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _MoodMixBanner extends StatelessWidget {
  const _MoodMixBanner({required this.mix});

  final Map<String, dynamic> mix;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(28),
      child: Stack(
        fit: StackFit.expand,
        children: [
          CoverPlaceholder(
            width: double.infinity,
            height: double.infinity,
            borderRadius: 28,
            imageUrl: mix['imageUrl'] as String?,
          ),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0x33000000),
                  Color(0x99000000),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0x66000000),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.auto_awesome,
                        size: 14,
                        color: AppColors.white,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        mix['badge'] as String,
                        style: const TextStyle(
                          color: AppColors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                Text(
                  mix['title'] as String,
                  style: const TextStyle(
                    color: AppColors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  mix['subtitle'] as String,
                  style: const TextStyle(
                    color: AppColors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            right: 16,
            bottom: 16,
            child: Container(
              width: 44,
              height: 44,
              decoration: const BoxDecoration(
                color: AppColors.white,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.play_arrow_rounded,
                color: AppColors.title,
                size: 28,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PlaylistCard extends StatelessWidget {
  const _PlaylistCard({required this.playlist});

  final Map<String, dynamic> playlist;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 124,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              CoverPlaceholder(
                width: 124,
                height: 124,
                borderRadius: 22,
                imageUrl: playlist['imageUrl'] as String?,
              ),
              Positioned(
                right: 8,
                bottom: 8,
                child: Container(
                  width: 28,
                  height: 28,
                  decoration: const BoxDecoration(
                    color: AppColors.white,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.play_arrow_rounded,
                    size: 18,
                    color: AppColors.title,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: Text(
                  playlist['title'] as String,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.title,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const Icon(
                Icons.more_vert,
                size: 16,
                color: AppColors.hint,
              ),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            '${playlist['songCount']} songs',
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

class _RecentlyPlayedTile extends StatelessWidget {
  const _RecentlyPlayedTile(this.song);

  final Map<String, dynamic> song;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          CoverPlaceholder(
            width: 52,
            height: 52,
            borderRadius: 16,
            imageUrl: song['imageUrl'] as String?,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  song['title'] as String,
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
                  song['artist'] as String,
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
            song['duration'] as String,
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

  final Map<String, dynamic> pick;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 140,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CoverPlaceholder(
            width: 140,
            height: 140,
            borderRadius: 22,
            imageUrl: pick['imageUrl'] as String?,
          ),
          const SizedBox(height: 8),
          Text(
            pick['title'] as String,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: AppColors.title,
              fontSize: 13,
              fontWeight: FontWeight.w700,
            ),
          ),
          if (pick['subtitle'] != null) ...[
            const SizedBox(height: 2),
            Text(
              pick['subtitle'] as String,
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
            '${pick['songCount']} songs',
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

  final Map<String, dynamic> artist;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 76,
      child: Column(
        children: [
          CoverPlaceholder(
            width: 72,
            height: 72,
            circle: true,
            imageUrl: artist['imageUrl'] as String?,
          ),
          const SizedBox(height: 8),
          Text(
            artist['name'] as String,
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
