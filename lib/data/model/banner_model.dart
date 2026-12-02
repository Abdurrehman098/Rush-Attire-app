class BannerModel {
  final String id;
  final String title;
  final String subtitle;
  final String imageUrl;
  final String buttonText;

  BannerModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.imageUrl,
    required this.buttonText,
  });

  factory BannerModel.fromMap(
      String id,
      Map<String, dynamic> data,
      ) {
    return BannerModel(
      id: id,
      title: data['title'] ?? '',
      subtitle: data['subtitle'] ?? '',
      imageUrl: data['imageUrl'] ?? '',
      buttonText: data['buttonText'] ?? '',
    );
  }
}