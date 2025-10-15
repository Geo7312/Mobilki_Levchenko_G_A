import 'package:json_annotation/json_annotation.dart';

part 'characters_dto.g.dart';

@JsonSerializable(createToJson: false)
class CharacterDto {
  final List<CharacterData>? data;

  const CharacterDto({this.data});

  factory CharacterDto.fromJson(Map<String, dynamic> json) => _$CharacterDtoFromJson(json);
}

@JsonSerializable(createToJson: false)
class CharacterData {
  final String? id;
  final String? name;
  final String? description;
  final String? image;
  final String? category;

  const CharacterData({
    this.id,
    this.name,
    this.description,
    this.image,
    this.category,
  });

  factory CharacterData.fromJson(Map<String, dynamic> json) => _$CharacterDataFromJson(json);
}