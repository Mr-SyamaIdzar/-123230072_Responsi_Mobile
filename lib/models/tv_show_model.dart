import 'package:hive/hive.dart';
part 'tv_show_model.g.dart';

@HiveType(typeId: 0)
class TvShow extends HiveObject {
  @HiveField(0)
  final int id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final double? price;

  @HiveField(3)
  final String? description;

  @HiveField(4)
  final String? image;

  @HiveField(5)
  final double? rating;

  @HiveField(6)
  final int? count;


  TvShow({
    required this.id,
    required this.title,
    this.price,
    this.description,
    this.image,
    this.rating,
    this.count,
  });

  factory TvShow.fromJson(Map<String, dynamic> json) {
    return TvShow(
      id: json['id'] ?? 0,
      title: json['title'] ?? 'Unknown',
      price: (json['price'] as num).toDouble(),
      description: json['description'],
      image: json['image'],
      rating: (json['rating']?['rate'] as num?)?.toDouble(),
      count: (json['rating']?['count'] as num).toInt(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'price': price,
      'description': description,
      'image': image,
      'rating': {'rate': rating},
      'count': {'count': count}
    };
  }
}
