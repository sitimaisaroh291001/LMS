import 'package:flutter/material.dart';
import 'package:learning_ms/core/constants/colors.dart';
import '../data/models/course_model.dart';
import '../widgets/course_card.dart';

class CourseListPage extends StatefulWidget {
  const CourseListPage({super.key});

  @override
  State<CourseListPage> createState() => _CourseListPageState();
}

class _CourseListPageState extends State<CourseListPage> {
  final List<String> categories = ['All', 'Design', 'Development', 'Marketing', 'Business'];
  String selectedCategory = 'All';
  String searchQuery = '';
  
  // Dummy data provided for UI demonstration as per requirements
  List<Course> get _allCourses {
    // Combine existing dummy data + add more for variety
    return [
      ...Course.myCourses,
      ...Course.popularCourses,
      const Course(
          id: '6',
          title: 'Business Strategy Masterclass',
          instructor: 'Michael Porter',
          imageUrl: 'https://picsum.photos/seed/business/300/200',
      ),
      const Course(
          id: '7',
          title: 'Advanced Figma',
          instructor: 'Design Daily',
          imageUrl: 'https://picsum.photos/seed/figma/300/200',
      ),
      const Course(
          id: '8',
          title: 'Flutter for Web',
          instructor: 'Flutter Team',
          imageUrl: 'https://picsum.photos/seed/flutterweb/300/200',
      ),
    ];
  }

  List<Course> get _filteredCourses {
    return _allCourses.where((course) {
      final matchesSearch = course.title.toLowerCase().contains(searchQuery.toLowerCase()) ||
          course.instructor.toLowerCase().contains(searchQuery.toLowerCase());
      
      // Since we don't have category field in model yet, we simulate it or ignore for now.
      // But let's assume filtering by category just returns all for now unless I add 'category' to model.
      // I'll stick to search for now as the primary filter.
      return matchesSearch;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Explore Courses'),
      ),
      body: Column(
        children: [
          _buildSearchBar(),
          _buildCategoryFilter(),
          Expanded(
            child: _filteredCourses.isEmpty
                ? const Center(child: Text('No courses found'))
                : GridView.builder(
                    padding: const EdgeInsets.all(16),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.75, // Adjust for Card height
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                    ),
                    itemCount: _filteredCourses.length,
                    itemBuilder: (context, index) {
                      return CourseCard(course: _filteredCourses[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: TextField(
        onChanged: (value) {
          setState(() {
            searchQuery = value;
          });
        },
        decoration: InputDecoration(
          hintText: 'Search courses...',
          prefixIcon: const Icon(Icons.search),
          fillColor: Colors.grey.shade100,
          filled: true,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide.none,
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        ),
      ),
    );
  }

  Widget _buildCategoryFilter() {
    return SizedBox(
      height: 60,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          final isSelected = category == selectedCategory;
          return Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: ChoiceChip(
              label: Text(category),
              selected: isSelected,
              onSelected: (selected) {
                setState(() {
                  selectedCategory = category;
                });
              },
              selectedColor: AppColors.primary,
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : Colors.black,
              ),
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: BorderSide(
                  color: isSelected ? AppColors.primary : Colors.grey.shade300,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
