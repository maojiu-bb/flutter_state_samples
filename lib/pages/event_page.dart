import 'package:flutter/material.dart';
import 'package:flutter_state_samples/entity/event_entity.dart';

class EventPage extends StatelessWidget {
  const EventPage({super.key, required this.event});

  final EventEntity event;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Event')),
      body: Text(event.toJson().toString()),
    );
  }
}
