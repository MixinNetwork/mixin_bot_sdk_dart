import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';

import 'message_status.dart';

part 'blaze_message_data.g.dart';

@JsonSerializable()
class BlazeMessageData {
  BlazeMessageData(
    this.conversationId,
    this.userId,
    this.messageId,
    this.category,
    this.data,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.source,
    this.representativeId,
    this.quoteMessageId,
    this.sessionId,
    this.expireIn,
  );

  factory BlazeMessageData.fromJson(Map<String, dynamic> json) =>
      _$BlazeMessageDataFromJson(json);

  @JsonKey(name: 'conversation_id')
  String conversationId;
  @JsonKey(name: 'user_id')
  String userId;
  @JsonKey(name: 'message_id')
  String messageId;
  @JsonKey(name: 'category')
  String? category;

  /// Standard padded base64, whichever form the server sent.
  @JsonKey(name: 'data', readValue: _readData)
  String data;
  @JsonKey(name: 'status')
  MessageStatus status;
  @JsonKey(name: 'created_at')
  DateTime createdAt;
  @JsonKey(name: 'updated_at')
  DateTime updatedAt;
  @JsonKey(name: 'source')
  String source;
  @JsonKey(name: 'representative_id')
  String? representativeId;
  @JsonKey(name: 'quote_message_id')
  String? quoteMessageId;
  @JsonKey(name: 'session_id')
  String sessionId;
  @JsonKey(name: 'silent')
  bool? silent;

  @JsonKey(name: 'expire_in', defaultValue: 0)
  int expireIn;

  Map<String, dynamic> toJson() => _$BlazeMessageDataToJson(this);

  // The server sends unpadded base64url in data_base64; old servers send
  // padded standard base64 in data.
  static Object _readData(Map<dynamic, dynamic> json, String key) =>
      base64.normalize((json['data_base64'] ?? json[key] ?? '') as String);

  String get senderId =>
      (representativeId?.isNotEmpty ?? false) ? representativeId! : userId;
}
