import 'package:flutter/material.dart';
import '../../core/constants/colors.dart';
import '../course/data/models/course_model.dart';
import '../announcement/data/models/banner_model.dart';
import '../course/widgets/course_card.dart';
import '../announcement/widgets/promo_banner.dart';
import '../announcement/pages/announcement_list_page.dart';
import '../course/pages/course_list_page.dart';
import '../profile/pages/profile_page.dart';
import 'widgets/dashboard_header.dart'; // Still in dashboard for now as it's specific

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const _HomeContent(),
    const CourseListPage(), 
    const ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: IndexedStack(
        index: _selectedIndex,
        children: _screens,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        backgroundColor: Colors.white,
        elevation: 10,
        indicatorColor: AppColors.primaryContainer,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home, color: AppColors.primary),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.book_outlined),
            selectedIcon: Icon(Icons.book, color: AppColors.primary),
            label: 'Explore', // Changed to Explore since it opens CourseList
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person, color: AppColors.primary),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class _HomeContent extends StatelessWidget {
  const _HomeContent();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const DashboardHeader(),
            const SizedBox(height: 16),
            _buildSectionHeader(context, 'Announcements', () {
               Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AnnouncementListPage()),
              );
            }),
            const SizedBox(height: 16),
            PromoBanner(banners: BannerModel.dummies),
            const SizedBox(height: 32),
            _buildSectionHeader(context, 'Continue Learning', () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const CourseListPage()),
              );
            }),
            const SizedBox(height: 16),
            SizedBox(
              height: 240,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 24),
                itemCount: Course.myCourses.length,
                itemBuilder: (context, index) {
                  return CourseCard(course: Course.myCourses[index]);
                },
              ),
            ),
            const SizedBox(height: 24),
            _buildSectionHeader(context, 'Popular Courses', () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const CourseListPage()),
              );
            }),
            const SizedBox(height: 16),
            SizedBox(
              height: 240,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 24),
                itemCount: Course.popularCourses.length,
                itemBuilder: (context, index) {
                  return CourseCard(course: Course.popularCourses[index]);
                },
              ),
            ),
            const SizedBox(height: 100), // Bottom padding for nav bar
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title, VoidCallback onSeeAll) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          TextButton(
            onPressed: onSeeAll,
            child: const Text('See All'),
          ),
        ],
      ),
    );
  }
}
