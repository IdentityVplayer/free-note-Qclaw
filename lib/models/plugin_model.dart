import 'package:hive/hive.dart';

part 'plugin_model.g.dart';

@HiveType(typeId: 1)
class Plugin extends HiveObject {
  @HiveField(0)
  String id;
  
  @HiveField(1)
  String name;
  
  @HiveField(2)
  String description;
  
  @HiveField(3)
  String version;
  
  @HiveField(4)
  String author;
  
  @HiveField(5)
  bool isEnabled;
  
  @HiveField(6)
  DateTime installedAt;
  
  Plugin({
    required this.id,
    required this.name,
    required this.description,
    required this.version,
    required this.author,
    this.isEnabled = true,
    required this.installedAt,
  });
}
