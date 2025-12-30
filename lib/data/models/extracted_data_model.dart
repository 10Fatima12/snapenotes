import 'package:hive/hive.dart';

part 'extracted_data_model.g.dart';

@HiveType(typeId: 0)
class ExtractedDataModel extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String content;

  @HiveField(2)
  String type; // 'text', 'qr', 'barcode'

  @HiveField(3)
  DateTime timestamp;

  ExtractedDataModel({
    required this.id,
    required this.content,
    required this.type,
    required this.timestamp,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'content': content,
    'type': type,
    'timestamp': timestamp.toIso8601String(),
  };

  factory ExtractedDataModel.fromJson(Map<String, dynamic> json) {
    return ExtractedDataModel(
      id: json['id'],
      content: json['content'],
      type: json['type'],
      timestamp: DateTime.parse(json['timestamp']),
    );
  }
}