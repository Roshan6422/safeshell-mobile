import 'package:hive/hive.dart';
part 'vault_file.g.dart';

@HiveType(typeId: 1)
class VaultFile extends HiveObject {
  @HiveField(0) String id;
  @HiveField(1) String name;
  @HiveField(2) String type; // image/video/doc/zip/...
  @HiveField(3) String encPath;
  @HiveField(4) DateTime createdAt;

  VaultFile({
    required this.id,
    required this.name,
    required this.type,
    required this.encPath,
    required this.createdAt,
  });
}
