import 'package:flutter/material.dart';
import 'package:venture_edu_pro/app_manager/my_appbar.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import 'package:venture_edu_pro/core/value/dimension.dart';
import 'package:venture_edu_pro/screens/dashboard/widgets/event_card.dart';
import 'package:venture_edu_pro/screens/events/events_controller.dart';

class GlobalEventsView extends BasePage<GlobalEventsController> {
  const GlobalEventsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppbar(title: 'Events'),
      body: SingleChildScrollView(
        child: Padding(
          padding: AppPaddings.all(16),
          child: Column(
            children: [
              ...controller.events.map((event) => EventCard(event: event)),
            ],
          ),
        ),
      ),
    );
  }
}
