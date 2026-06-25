import 'package:flutter/material.dart';
import 'content/public_home.dart';
import 'content/gallery_screen.dart';
import 'account/account_screen.dart';
import '../config/theme.dart';

class MainLayout extends StatefulWidget {
  final String userRole;

  const MainLayout({super.key, required this.userRole});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _currentIndex = 1;

  late List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _screens = [
      const GalleryScreen(),
      PublicHomeScreen(role: widget.userRole),
      AccountScreen(role: widget.userRole),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: _screens[_currentIndex],

      bottomNavigationBar: SafeArea(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 64, vertical: 12),
          decoration: BoxDecoration(
            color: PrigelTheme.primaryBlue,
            borderRadius: BorderRadius.circular(35),
            boxShadow: [
              BoxShadow(
                color: PrigelTheme.primaryBlue.withValues(alpha: 0.4),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildIconBtn(
                0,
                Icons.explore_outlined,
                Icons.explore_rounded,
                'Galeri',
              ),
              _buildIconBtn(
                1,
                Icons.home_outlined,
                Icons.home_rounded,
                'Beranda',
              ),
              _buildIconBtn(
                2,
                Icons.person_outline_rounded,
                Icons.person_rounded,
                'Profil',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIconBtn(
    int index,
    IconData iconOutlined,
    IconData iconFilled,
    String label,
  ) {
    bool isSelected = _currentIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _currentIndex = index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: isSelected
                  ? Colors.white.withValues(alpha: 0.2)
                  : Colors.transparent,
              shape: BoxShape.circle,
            ),
            child: Icon(
              isSelected ? iconFilled : iconOutlined,
              color: Colors.white,
              size: 28,
            ),
          ),
          const SizedBox(height: 1),
          Text(
            label,
            style: const TextStyle(color: Colors.white, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
