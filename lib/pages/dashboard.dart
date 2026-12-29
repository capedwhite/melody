import 'package:material_ui/material_ui.dart';
import 'package:melody/pages/dashboardpages/discover_page.dart';
import 'package:melody/pages/dashboardpages/home_page.dart';
import 'package:melody/pages/dashboardpages/library_page.dart';
import 'package:melody/pages/dashboardpages/profile_page.dart';
import 'package:melody/theme/app_colors.dart';

class MyDashboard extends StatefulWidget {
  const MyDashboard({super.key});

  @override
  State<MyDashboard> createState() => _MyDashboardState();
}

class _MyDashboardState extends State<MyDashboard> {
  int _currentIndex = 0;

  static const _pages = [
    HomePage(),
    LibraryPage(),
    DiscoverPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: _DashboardNavBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }
}

class _DashboardNavBar extends StatelessWidget {
  const _DashboardNavBar({
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  static const _items = [
    (Icons.home_outlined, Icons.home, 'Home'),
    (Icons.library_music_outlined, Icons.library_music, 'Library'),
    (Icons.explore_outlined, Icons.explore, 'Discover'),
    (Icons.person_outline, Icons.person, 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(
          top: BorderSide(color: AppColors.line),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
          child: Row(
            children: [
              for (var i = 0; i < _items.length; i++)
                Expanded(
                  child: GestureDetector(
                    onTap: () => onTap(i),
                    behavior: HitTestBehavior.opaque,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 180),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: currentIndex == i
                                ? AppColors.accent
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(22),
                          ),
                          child: Icon(
                            currentIndex == i ? _items[i].$2 : _items[i].$1,
                            color: currentIndex == i
                                ? AppColors.title
                                : AppColors.hint,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _items[i].$3,
                          style: TextStyle(
                            color: currentIndex == i
                                ? AppColors.title
                                : AppColors.hint,
                            fontSize: 12,
                            fontWeight: currentIndex == i
                                ? FontWeight.w700
                                : FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
