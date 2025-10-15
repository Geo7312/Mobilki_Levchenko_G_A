import 'package:flutter/material.dart';
import '../dtos/characters_dto.dart';
import '../../domain/models/card.dart';

const _imagePlaceholder = 'https://i.imgur.com/6V7R5yq.png';

extension CharacterDataDtoToModel on CharacterData {
  CardData toDomain() => CardData(
    name ?? 'Italian Brainrot',
    descriptionText: description ?? 'No description available',
    imageUrl: image ?? _imagePlaceholder,
    icon: _getIconByCategory(category),
  );

  String _makeDescriptionText(String? born, String? died) {
    return born != null && died != null
        ? '$born - $died'
        : born != null
        ? 'born: $born'
        : died != null
        ? 'died: $died'
        : '';
  }

  IconData _getIconByCategory(String? category) {
    switch (category) {
      case 'legendary': return Icons.auto_awesome;
      case 'mammal': return Icons.pets;
      case 'hybrid': return Icons.merge;
      case 'mysterious': return Icons.visibility_off;
      case 'bird': return Icons.flight;
      case 'digital': return Icons.computer;
      case 'plant-animal': return Icons.eco;
      case 'primate': return Icons.psychology;
      case 'mechanical': return Icons.build;
      case 'mystical': return Icons.auto_awesome;
      case 'aquatic': return Icons.water;
      default: return Icons.emoji_emotions;
    }
  }
}