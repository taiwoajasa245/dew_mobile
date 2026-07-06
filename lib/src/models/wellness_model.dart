class TopicModel {
  final String title;
  final String duration;
  final String imagePath;

  const TopicModel({
    required this.title,
    required this.duration,
    required this.imagePath,
  });
}

class SoundModel {
  final String id;
  final String title;
  final String duration;
  final String category;
  final String imagePath;
  final bool isFavorite;

  const SoundModel({
    required this.id,
    required this.title,
    required this.duration,
    required this.category,
    required this.imagePath,
    this.isFavorite = false,
  });

  SoundModel copyWith({
    String? id,
    String? title,
    String? duration,
    String? category,
    String? imagePath,
    bool? isFavorite,
  }) {
    return SoundModel(
      id: id ?? this.id,
      title: title ?? this.title,
      duration: duration ?? this.duration,
      category: category ?? this.category,
      imagePath: imagePath ?? this.imagePath,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}
