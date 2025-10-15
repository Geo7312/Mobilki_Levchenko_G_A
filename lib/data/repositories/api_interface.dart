import 'package:mobilki/domain/models/card.dart';

abstract class ApiInterface {
  Future<List<CardData>?> loadData();
}