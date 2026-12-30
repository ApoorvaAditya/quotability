// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quote_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TurnModel _$TurnModelFromJson(Map<String, dynamic> json) => _TurnModel(
  words: json['words'] as String,
  speaker: json['speaker'] as String?,
  verb: json['verb'] as String?,
  saidTo: json['saidTo'] as String?,
);

Map<String, dynamic> _$TurnModelToJson(_TurnModel instance) =>
    <String, dynamic>{
      'words': instance.words,
      'speaker': instance.speaker,
      'verb': instance.verb,
      'saidTo': instance.saidTo,
    };

_QuoteModel _$QuoteModelFromJson(Map<String, dynamic> json) => _QuoteModel(
  id: json['id'] as String,
  turns: (json['turns'] as List<dynamic>)
      .map((e) => TurnModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  saidOn: json['saidOn'] as String,
  createdAt: json['createdAt'] as String,
  updatedAt: json['updatedAt'] as String,
  situation: json['situation'] as String?,
  place: json['place'] as String?,
  isFavorite: json['isFavorite'] as bool? ?? false,
  isPrivate: json['isPrivate'] as bool? ?? false,
  tags:
      (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
);

Map<String, dynamic> _$QuoteModelToJson(_QuoteModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'turns': instance.turns,
      'saidOn': instance.saidOn,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
      'situation': instance.situation,
      'place': instance.place,
      'isFavorite': instance.isFavorite,
      'isPrivate': instance.isPrivate,
      'tags': instance.tags,
    };
