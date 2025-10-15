import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:mobilki/data/dtos/characters_dto.dart';
import 'package:mobilki/data/mappers/characters_mapper.dart';
import 'package:mobilki/data/repositories/api_interface.dart';
import 'package:mobilki/domain/models/card.dart';
import 'dart:convert';
import 'package:flutter/services.dart';

class ItalianRepository extends ApiInterface {
  static final Dio _dio = Dio()
    ..interceptors.add(PrettyDioLogger(
      requestHeader: true,
      requestBody: true,
    ));

  @override
  Future<List<CardData>?> loadData({
    String? q,
    int page = 1,
    int pageSize = 25,
  }) async {
    try {
      final String jsonString = await rootBundle.loadString('assets/italian_brainrots.json');
      final Map<String, dynamic> jsonData = json.decode(jsonString);

      final CharacterDto dto = CharacterDto.fromJson(jsonData);
      List<CardData>? data = dto.data?.map((e) => e.toDomain()).toList();

      if (q != null && q.isNotEmpty) {
        data = data?.where((character) =>
        character.text.toLowerCase().contains(q.toLowerCase()) ||
            character.descriptionText.toLowerCase().contains(q.toLowerCase())
        ).toList();
      }

      return data;
    } catch (e) {
      print('Error loading from JSON: $e');
      return _getFallbackData(q);
    }
  }

  // Fallback на случай если JSON не загрузится
  List<CardData>? _getFallbackData(String? q) {
    final fallbackJson = {
      "data": [
        {
          "id": "1",
          "name": "Trippa Troppa Tralala",
          "description": "Legendary godlike entity of brainrot fusion",
          "image": "https://i.imgur.com/8u9aZ1W.jpeg",
          "category": "legendary"
        },
        {
          "id": "2",
          "name": "Tralalero Tralala",
          "description": "Playing Fortnite with grandma arrival",
          "image": "https://i.imgur.com/7RZVZaL.jpeg",
          "category": "mammal"
        }
      ]
    };

    try {
      final CharacterDto dto = CharacterDto.fromJson(fallbackJson);
      List<CardData>? data = dto.data?.map((e) => e.toDomain()).toList();

      if (q != null && q.isNotEmpty) {
        data = data?.where((character) =>
            character.text.toLowerCase().contains(q.toLowerCase())
        ).toList();
      }

      return data;
    } catch (e) {
      return null;
    }
  }
}