import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_state_samples/routes/route_config.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'package:flutter_state_samples/controller/event_controller.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.title});

  final String title;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late EventController _eventController;

  @override
  void initState() {
    super.initState();

    _eventController = context.read<EventController>();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await _eventController.fetchEvents();
    });
  }

  @override
  Widget build(BuildContext context) {
    final eventController = context.watch<EventController>();

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 60,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: TextField(
          controller: eventController.searchController,
          focusNode: eventController.searchFocusNode,
          onChanged: (value) => eventController.searchEvents(value),
          style: TextStyle(color: Colors.black, fontSize: 15),
          decoration: InputDecoration(
            hintText: "Search",
            hintStyle: TextStyle(
              color: Colors.black.withOpacity(0.5),
              fontSize: 15,
            ),
            prefixIcon: Icon(Icons.search),
            border: OutlineInputBorder(
              borderSide: BorderSide.none,
              borderRadius: BorderRadius.circular(16),
            ),
            filled: true,
            fillColor: Colors.white.withOpacity(0.5),
            contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide.none,
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          cursorColor: Colors.black,
        ),
        actions: [
          GestureDetector(
            onTap: () => eventController.fetchEvents(),
            child: Icon(Icons.refresh),
          ),
          SizedBox(width: 20),
        ],
      ),
      body:
          eventController.isLoading
              ? const Center(child: CircularProgressIndicator())
              : ListView.builder(
                itemCount: eventController.filteredEventList.length,
                itemBuilder: (BuildContext context, int index) {
                  final event = eventController.filteredEventList[index];

                  return ListTile(
                    onTap:
                        () => context.pushNamed(
                          RouteConfig.event,
                          queryParameters: {
                            "event": jsonEncode(event.toJson()),
                          },
                        ),
                    leading: Image.network(event.actor.avatarUrl),
                    title: Text(event.repo.name),
                    subtitle: Text(event.type),
                    trailing: Text(event.createdAt.toIso8601String()),
                  );
                },
              ),
    );
  }
}
