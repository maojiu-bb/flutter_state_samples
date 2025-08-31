import 'package:flutter/material.dart';
import 'package:flutter_state_samples/entity/event_entity.dart';
import 'package:flutter_state_samples/repository/event_repository.dart';

class EventController extends ChangeNotifier {
  List<EventEntity> eventList = [];

  List<EventEntity> filteredEventList = [];

  bool isLoading = false;

  final TextEditingController searchController = TextEditingController();

  final FocusNode searchFocusNode = FocusNode();

  Future<void> fetchEvents() async {
    isLoading = true;
    notifyListeners();

    final events = await EventRepository.shared.getEvents();
    if (events.isNotEmpty) {
      eventList = events;
      filteredEventList = eventList;
      isLoading = false;
      notifyListeners();
    }
  }

  void searchEvents(String value) {
    if (value.isEmpty) {
      filteredEventList = eventList;
      notifyListeners();
      return;
    }

    filteredEventList =
        eventList
            .where(
              (event) =>
                  event.repo.name.toLowerCase().contains(value.toLowerCase()) ||
                  event.actor.login.toLowerCase().contains(
                    value.toLowerCase(),
                  ) ||
                  event.type.toLowerCase().contains(value.toLowerCase()) ||
                  event.createdAt.toIso8601String().toLowerCase().contains(
                    value.toLowerCase(),
                  ),
            )
            .toList();
    notifyListeners();
  }

  @override
  void dispose() {
    searchController.dispose();
    searchFocusNode.dispose();
    eventList.clear();

    super.dispose();
  }
}
