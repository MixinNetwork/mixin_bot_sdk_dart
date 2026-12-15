import 'package:mixin_bot_sdk_dart/mixin_bot_sdk_dart.dart';
import 'package:test/test.dart';

Map<String, dynamic> _accountJson() => {
  'user_id': 'u',
  'identity_number': '1',
  'phone': '',
  'biography': '',
  'relationship': 'ME',
  'mute_until': '0001-01-01T00:00:00Z',
  'created_at': '2026-01-01T00:00:00Z',
  'is_verified': false,
  'is_scam': false,
  'session_id': 's',
  'pin_token_base64': 'PgZHafXZXPBtJA4dKFf0kO4IHPOZouJJFSkr3zkn8Ws',
  'code_id': 'c',
  'code_url': 'https://mixin.one/codes/c',
  'device_status': 'ok',
  'has_safe': true,
  'has_pin': true,
  'has_emergency_contact': false,
  'receive_message_source': 'EVERYBODY',
  'accept_conversation_source': 'EVERYBODY',
  'accept_search_source': 'EVERYBODY',
  'fiat_currency': 'USD',
  'transfer_notification_threshold': 100.0,
  'transfer_confirmation_threshold': 100.0,
  'tip_counter': 1,
  'tip_key_base64': '',
};

void main() {
  group('Account.fromJson pin token', () {
    test('parses when pin_token is absent', () {
      final account = Account.fromJson(_accountJson());
      expect(account.pinToken, isNull);
      expect(
        account.pinTokenBase64,
        'PgZHafXZXPBtJA4dKFf0kO4IHPOZouJJFSkr3zkn8Ws',
      );
    });

    test('still reads pin_token from older servers', () {
      final account = Account.fromJson({..._accountJson(), 'pin_token': 'old'});
      expect(account.pinToken, 'old');
    });
  });
}
