import 'package:hive/hive.dart';

part 'preferences.g.dart';

@HiveType(typeId: 0)
class Preferences{
  @HiveField(0)
  int fontSize;

  @HiveField(1)
  int fontColor;

  @HiveField(2)
  int bgColor;

  Preferences(this.fontSize, this.fontColor, this.bgColor);
}