class Course {
  final String id;
  final String title;
  final String instructor;
  final String imageUrl;
  final double progress; // 0.0 to 1.0
  final String description;
  final double rating;
  final String price;
  final String duration;
  final int totalStudents;

  const Course({
    required this.id,
    required this.title,
    required this.instructor,
    required this.imageUrl,
    this.progress = 0.0,
    this.description = 'Learn this amazing skill from industry experts. This course covers everything you need to know to get started and master the topic.',
    this.rating = 4.8,
    this.price = 'Rp 299.000',
    this.duration = '12 Hours',
    this.totalStudents = 1205,
  });

  static List<Course> get myCourses => [
        const Course(
          id: '1',
          title: 'Flutter Advanced Routing',
          instructor: 'Eko Kurniawan',
          imageUrl: 'https://picsum.photos/seed/flutter/300/200',
          progress: 0.75,
          description: 'Master navigation in Flutter using GoRouter and Navigator 2.0. Clean routing for scalable apps.',
          rating: 4.9,
          duration: '6 Hours',
        ),
        const Course(
          id: '2',
          title: 'Clean Architecture 101',
          instructor: 'Robert C. Martin',
          imageUrl: 'https://picsum.photos/seed/clean/300/200',
          progress: 0.30,
          description: 'Understand the core principles of Clean Architecture and how to apply them in real-world projects.',
          rating: 5.0,
          duration: '10 Hours',
        ),
      ];

  static List<Course> get popularCourses => [
        const Course(
          id: '3',
          title: 'UI/UX Design Masterclass',
          instructor: 'Google Design Team',
          imageUrl: 'https://picsum.photos/seed/uiux/300/200',
          rating: 4.7,
          price: 'Rp 450.000',
        ),
        const Course(
          id: '4',
          title: 'Python for Data Science',
          instructor: 'Andrew Ng',
          imageUrl: 'https://picsum.photos/seed/python/300/200',
          rating: 4.9,
          price: 'Rp 500.000',
        ),
        const Course(
          id: '5',
          title: 'Digital Marketing Zero to Hero',
          instructor: 'Seth Godin',
          imageUrl: 'https://picsum.photos/seed/marketing/300/200',
          rating: 4.6,
          price: 'Rp 250.000',
        ),
      ];
}
