import 'package:hive/hive.dart';

part 'spell_model.g.dart';

@HiveType(typeId: 0)
class SpellModel {
  @HiveField(0)
  String? spell;

  @HiveField(1)
  String? use;

  @HiveField(2)
  int? index;

  SpellModel({this.spell, this.use, this.index});

  SpellModel.fromJson(Map<String, dynamic> json) {
    spell = json['spell'];
    use = json['use'];
    index = json['index'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['spell'] = spell;
    data['use'] = use;
    data['index'] = index;
    return data;
  }
}
