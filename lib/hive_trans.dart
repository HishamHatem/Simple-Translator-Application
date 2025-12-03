import 'package:hive/hive.dart';

part 'hive_trans.g.dart';

@HiveType(typeId: 1)
class HiveTrans {
  @HiveField(1)
  final String originalText;
  @HiveField(2)
  final String translatedText;
  @HiveField(3)
  final String fromLang;
  @HiveField(4)
  final String toLang;
  @HiveField(5)
  final String matchesJson;

  HiveTrans({
    required this.originalText,
    required this.translatedText,
    required this.fromLang,
    required this.toLang,
    required this.matchesJson,
  });
}
