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
