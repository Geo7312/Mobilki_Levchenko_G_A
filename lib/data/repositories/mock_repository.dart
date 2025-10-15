import 'package:flutter/material.dart';
import 'package:mobilki/domain/models/card.dart';

import 'api_interface.dart';

class MockRepository extends ApiInterface {
  @override
  Future<List<CardData>?> loadData() async {
    return [
      CardData(
          'Freeze',
          descriptionText: 'so cold...',
          imageUrl: ''
      ),
      CardData(
          'Hi',
          descriptionText: 'pretty face',
          icon: Icons.hail,
          imageUrl: ''
      ),
      CardData(
          'Orange',
          descriptionText: 'I like',
          icon: Icons.warning,
          imageUrl: ''
      ),
    ];
  }
}