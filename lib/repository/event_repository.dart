import 'dart:convert';

import 'package:flutter_state_samples/entity/event_entity.dart';
import 'package:flutter_state_samples/network/network_util.dart';

class EventRepository {
  static EventRepository? _instance;

  static EventRepository get shared => _instance ??= EventRepository();

  Future<List<EventEntity>> getEvents() async {
    final response = await NetworkUtil.shared.get(
      'https://api.github.com/events',
    );
    if (response.statusCode == 200) {
      return (jsonDecode(response.body) as List)
          .map((e) => EventEntity.fromJson(e))
          .toList();
    } else {
      throw Exception('Failed to load events');
    }
  }
}
