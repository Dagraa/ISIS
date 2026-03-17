// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ItemStruct extends BaseStruct {
  ItemStruct({
    String? meetingSummary,
    String? meetingName,
    String? audioUrl,
    String? notionUrl,
    String? topicsCovered,
    String? transcription,
  })  : _meetingSummary = meetingSummary,
        _meetingName = meetingName,
        _audioUrl = audioUrl,
        _notionUrl = notionUrl,
        _topicsCovered = topicsCovered,
        _transcription = transcription;

  // "meetingSummary" field.
  String? _meetingSummary;
  String get meetingSummary => _meetingSummary ?? '';
  set meetingSummary(String? val) => _meetingSummary = val;

  bool hasMeetingSummary() => _meetingSummary != null;

  // "meetingName" field.
  String? _meetingName;
  String get meetingName => _meetingName ?? '';
  set meetingName(String? val) => _meetingName = val;

  bool hasMeetingName() => _meetingName != null;

  // "audioUrl" field.
  String? _audioUrl;
  String get audioUrl => _audioUrl ?? '';
  set audioUrl(String? val) => _audioUrl = val;

  bool hasAudioUrl() => _audioUrl != null;

  // "notionUrl" field.
  String? _notionUrl;
  String get notionUrl => _notionUrl ?? '';
  set notionUrl(String? val) => _notionUrl = val;

  bool hasNotionUrl() => _notionUrl != null;

  // "topicsCovered" field.
  String? _topicsCovered;
  String get topicsCovered => _topicsCovered ?? '';
  set topicsCovered(String? val) => _topicsCovered = val;

  bool hasTopicsCovered() => _topicsCovered != null;

  // "transcription" field.
  String? _transcription;
  String get transcription => _transcription ?? '';
  set transcription(String? val) => _transcription = val;

  bool hasTranscription() => _transcription != null;

  static ItemStruct fromMap(Map<String, dynamic> data) => ItemStruct(
        meetingSummary: data['meetingSummary'] as String?,
        meetingName: data['meetingName'] as String?,
        audioUrl: data['audioUrl'] as String?,
        notionUrl: data['notionUrl'] as String?,
        topicsCovered: data['topicsCovered'] as String?,
        transcription: data['transcription'] as String?,
      );

  static ItemStruct? maybeFromMap(dynamic data) =>
      data is Map ? ItemStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'meetingSummary': _meetingSummary,
        'meetingName': _meetingName,
        'audioUrl': _audioUrl,
        'notionUrl': _notionUrl,
        'topicsCovered': _topicsCovered,
        'transcription': _transcription,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'meetingSummary': serializeParam(
          _meetingSummary,
          ParamType.String,
        ),
        'meetingName': serializeParam(
          _meetingName,
          ParamType.String,
        ),
        'audioUrl': serializeParam(
          _audioUrl,
          ParamType.String,
        ),
        'notionUrl': serializeParam(
          _notionUrl,
          ParamType.String,
        ),
        'topicsCovered': serializeParam(
          _topicsCovered,
          ParamType.String,
        ),
        'transcription': serializeParam(
          _transcription,
          ParamType.String,
        ),
      }.withoutNulls;

  static ItemStruct fromSerializableMap(Map<String, dynamic> data) =>
      ItemStruct(
        meetingSummary: deserializeParam(
          data['meetingSummary'],
          ParamType.String,
          false,
        ),
        meetingName: deserializeParam(
          data['meetingName'],
          ParamType.String,
          false,
        ),
        audioUrl: deserializeParam(
          data['audioUrl'],
          ParamType.String,
          false,
        ),
        notionUrl: deserializeParam(
          data['notionUrl'],
          ParamType.String,
          false,
        ),
        topicsCovered: deserializeParam(
          data['topicsCovered'],
          ParamType.String,
          false,
        ),
        transcription: deserializeParam(
          data['transcription'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'ItemStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ItemStruct &&
        meetingSummary == other.meetingSummary &&
        meetingName == other.meetingName &&
        audioUrl == other.audioUrl &&
        notionUrl == other.notionUrl &&
        topicsCovered == other.topicsCovered &&
        transcription == other.transcription;
  }

  @override
  int get hashCode => const ListEquality().hash([
        meetingSummary,
        meetingName,
        audioUrl,
        notionUrl,
        topicsCovered,
        transcription
      ]);
}

ItemStruct createItemStruct({
  String? meetingSummary,
  String? meetingName,
  String? audioUrl,
  String? notionUrl,
  String? topicsCovered,
  String? transcription,
}) =>
    ItemStruct(
      meetingSummary: meetingSummary,
      meetingName: meetingName,
      audioUrl: audioUrl,
      notionUrl: notionUrl,
      topicsCovered: topicsCovered,
      transcription: transcription,
    );
