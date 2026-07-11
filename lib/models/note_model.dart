import 'package:hive/hive.dart';

part 'note_model.g.dart';

@HiveType(typeId: 0)
class Note extends HiveObject {
  @HiveField(0)
  String id;
  
  @HiveField(1)
  String title;
  
  @HiveField(2)
  String content;
  
  @HiveField(3)
  DateTime createdAt;
  
  @HiveField(4)
  DateTime updatedAt;
  
  @HiveField(5)
  List<String> tags;
  
  @HiveField(6)
  String folder;
  
  @HiveField(7)
  bool isFavorite;
  
  @HiveField(8)
  bool isSynced;
  
  @HiveField(9)
  String? remotePath;
  
  Note({
    required this.id,
    required this.title,
    required this.content,
    required this.createdAt,
    required this.updatedAt,
    this.tags = const [],
    this.folder = 'default',
    this.isFavorite = false,
    this.isSynced = false,
    this.remotePath,
  });
}
