import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_state_samples/controller/event_controller.dart';
import 'package:flutter_state_samples/entity/event_entity.dart';
import 'package:flutter_state_samples/pages/event_page.dart';
import 'package:flutter_state_samples/pages/home_page.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class RouteConfig {
  static const String home = '/';
  static const String event = '/event';

  static final GoRouter routes = GoRouter(
    routes: [
      GoRoute(
        path: home,
        name: home,
        builder:
            (context, state) => ChangeNotifierProvider(
              create: (BuildContext context) {
                return EventController();
              },
              child: const HomePage(title: 'Home'),
            ),
      ),
      GoRoute(
        path: event,
        name: event,
        builder: (context, state) {
          final eventJson = state.uri.queryParameters['event'];
          final event = EventEntity.fromJson(jsonDecode(eventJson!));

          return EventPage(event: event);
        },
      ),
    ],
    initialLocation: home,
    redirect: (context, state) {
      return null;
    },
  );
}
