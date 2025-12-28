class Course {
  final String id;
  final String title;
  final String instructor;
  final String imageUrl;
  final double progress; // 0.0 to 1.0

  const Course({
    required this.id,
    required this.title,
    required this.instructor,
    required this.imageUrl,
    this.progress = 0.0,
  });

  static List<Course> get myCourses => [
        const Course(
          id: '1',
          title: 'Flutter Advanced Routing',
          instructor: 'Eko Kurniawan',
          imageUrl: 'https://picsum.photos/seed/flutter/300/200',
          progress: 0.75,
        ),
        const Course(
          id: '2',
          title: 'Clean Architecture 101',
          instructor: 'Robert C. Martin',
          imageUrl: 'https://picsum.photos/seed/clean/300/200',
          progress: 0.30,
        ),
      ];

  static List<Course> get popularCourses => [
        const Course(
          id: '3',
          title: 'UI/UX Design Masterclass',
          instructor: 'Google Design Team',
          imageUrl: 'https://picsum.photos/seed/uiux/300/200',
        ),
        const Course(
          id: '4',
          title: 'Python for Data Science',
          instructor: 'Andrew Ng',
          imageUrl: 'https://picsum.photos/seed/python/300/200',
        ),
        const Course(
          id: '5',
          title: 'Digital Marketing Zero to Hero',
          instructor: 'Seth Godin',
          imageUrl: 'https://picsum.photos/seed/marketing/300/200',
        ),
      ];
}

class BannerModel {
  final String id;
  final String title;
  final String description;
  final String imageUrl;

  const BannerModel({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
  });

  static List<BannerModel> get dummies => [
    const BannerModel(
      id: '1',
      title: 'New Course Available!',
      description: 'Master Flutter 3.0 today.',
      imageUrl: 'https://picsum.photos/seed/banner1/600/300',
    ),
     const BannerModel(
      id: '2',
      title: 'Student Discount',
      description: 'Get 50% off for Telkom University students.',
      imageUrl: 'https://picsum.photos/seed/banner2/600/300',
    ),
  ];
}
