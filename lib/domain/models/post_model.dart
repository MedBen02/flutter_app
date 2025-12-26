import 'package:hive/hive.dart';

part 'post_model.g.dart';

@HiveType(typeId: 0)
class PostModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String? imageUrl;

  @HiveField(3)
  final DateTime whenPay;

  @HiveField(4)
  final DateTime whenNotify;

  @HiveField(5)
  final String? notes;

  @HiveField(6)
  final String userId;

  PostModel({
    required this.id,
    required this.name,
    required this.whenPay,
    required this.whenNotify,
    required this.userId,
    this.imageUrl,
    this.notes,
  });

  // Convert from Map (for compatibility with old API if needed)
  factory PostModel.fromMap(Map<String, dynamic> map) {
    return PostModel(
      id: map['id']?.toString() ?? '',
      name: map['name'] ?? map['title'] ?? '',
      whenPay: map['whenPay'] != null
          ? (map['whenPay'] is DateTime
              ? map['whenPay'] as DateTime
              : DateTime.parse(map['whenPay']))
          : DateTime.now(),
      whenNotify: map['whenNotify'] != null
          ? (map['whenNotify'] is DateTime
              ? map['whenNotify'] as DateTime
              : DateTime.parse(map['whenNotify']))
          : DateTime.now(),
      userId: map['userId']?.toString() ?? '',
      imageUrl: map['imageUrl'],
      notes: map['notes'],
    );
  }

  // Convert to Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'imageUrl': imageUrl,
      'whenPay': whenPay.toIso8601String(),
      'whenNotify': whenNotify.toIso8601String(),
      'userId': userId,
      'notes': notes,
    };
  }
}
