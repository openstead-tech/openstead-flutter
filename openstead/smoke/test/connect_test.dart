import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() {
  test('Flutter SDK reads the expected Openstead Studio fixture', () async {
    final client = SupabaseClient(
      Platform.environment['OPENSTEAD_URL']!,
      Platform.environment['OPENSTEAD_PUBLISHABLE_KEY']!,
    );
    addTearDown(client.dispose);
    final rows = await client
        .from('openstead_connect_sdk_probe')
        .select('id,marker')
        .limit(2);
    expect(rows, [{'id': 27, 'marker': 'studio-sdk-isolated'}]);
  });
}
