// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'characters_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CharacterDto _$CharacterDtoFromJson(Map<String, dynamic> json) => CharacterDto(
  data: (json['data'] as List<dynamic>?)
      ?.map((e) => CharacterData.fromJson(e as Map<String, dynamic>))
      .toList(),
);

CharacterData _$CharacterDataFromJson(Map<String, dynamic> json) =>
    CharacterData(
      id: json['id'] as String?,
      name: json['name'] as String?,
      description: json['description'] as String?,
      image: json['image'] as String?,
      category: json['category'] as String?,
    );
