import 'dart:convert';

import 'package:mixin_bot_sdk_dart/mixin_bot_sdk_dart.dart';
import 'package:test/test.dart';

Map<String, dynamic> _json(Map<String, dynamic> payload) => {
  'conversation_id': 'c',
  'user_id': 'u',
  'message_id': 'm',
  'category': 'PLAIN_TEXT',
  'status': 'SENT',
  'created_at': '2026-12-15T00:00:00Z',
  'updated_at': '2026-12-15T00:00:00Z',
  'source': 'CREATE_MESSAGE',
  'session_id': 's',
  ...payload,
};

void main() {
  // Bytes chosen so the base64url form has '-' and '_' and needs padding.
  final bytes = [104, 105, 62, 255];

  test('reads unpadded base64url data_base64 as standard base64', () {
    final data = BlazeMessageData.fromJson(_json({'data_base64': 'aGk-_w'}));
    expect(data.data, 'aGk+/w==');
    expect(base64Decode(data.data), bytes);
  });

  test('falls back to data from old servers', () {
    final data = BlazeMessageData.fromJson(_json({'data': 'aGk+/w=='}));
    expect(base64Decode(data.data), bytes);
  });

  test('round-trips through toJson', () {
    final data = BlazeMessageData.fromJson(_json({'data_base64': 'aGk-_w'}));
    expect(BlazeMessageData.fromJson(data.toJson()).data, 'aGk+/w==');
  });

  test('status entries without a payload parse', () {
    expect(BlazeMessageData.fromJson(_json({})).data, '');
  });
}
