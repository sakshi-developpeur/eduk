import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import 'package:venture_edu_pro/app_manager/loading_widget.dart';
import 'package:venture_edu_pro/app_manager/my_appbar.dart';
import 'package:venture_edu_pro/app_manager/no_data_found_widget.dart';
import 'package:venture_edu_pro/app_manager/user_data.dart';
import 'package:venture_edu_pro/app_manager/utils/app_color.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import 'package:venture_edu_pro/core/value/dimension.dart';
import '../controllers/event_controller.dart';
import '../../../../data_modal/event_models.dart';
import '../widgets/event_card.dart';
import '../widgets/event_form.dart';
import '../widgets/event_statistics_card.dart';

class EventsView extends BasePage<EventController> {
  const EventsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      appBar: MyAppbar(
        title: 'Events Management',
        action: [
          IconButton(
            onPressed: () => controller.loadEvents(),
            icon: Icon(Icons.refresh, color: AppColor.primaryColor),
            tooltip: 'Refresh',
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading) {
          return const LoadingWidget();
        }

        return SingleChildScrollView(
          child: Column(
            children: [
              // Statistics Card
              const EventStatisticsCard(),

              // Filters and Search
              _buildFiltersSection(controller),

              // Events List
              controller.filteredEvents.isEmpty
                  ? const NoDataFoundWidget()
                  : _buildEventsList(controller),
            ],
          ),
        );
      }),
      floatingActionButton:  (UserData().getLoginData.role!.toUpperCase() == "HR" ||
              UserData().getLoginData.role!.toUpperCase() == "ADMIN")? FloatingActionButton(
        onPressed: () => _showAddEventDialog(context, controller),
        backgroundColor: AppColor.primaryColor,
        child: const Icon(Icons.add, color: Colors.white),
      ):null
    );
  }

  Widget _buildFiltersSection(EventController controller) {
    return Container(
      margin: AppPaddings.symmetric(h: 16, v: 8),
      padding: AppPaddings.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: AppRadius.all(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Search Bar
          TextField(
            onChanged: controller.updateSearchQuery,
            decoration: InputDecoration(
              hintText: 'Search events...',
              prefixIcon: Icon(Icons.search, color: Colors.grey[600]),
              suffixIcon: controller.searchQuery.value.isNotEmpty
                  ? IconButton(
                      onPressed: () => controller.updateSearchQuery(''),
                      icon: Icon(Icons.clear, color: Colors.grey[600]),
                    )
                  : null,
              border: OutlineInputBorder(
                borderRadius: AppRadius.all(8),
                borderSide: BorderSide(color: AppColor.borderColor),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: AppRadius.all(8),
                borderSide: BorderSide(color: AppColor.borderColor),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: AppRadius.all(8),
                borderSide: BorderSide(color: AppColor.primaryColor),
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Filter Chips
          Row(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _buildFilterChip(
                        'All Types',
                        'all',
                        controller.selectedTypeFilter.value,
                      ),
                      const SizedBox(width: 8),
                      ...EventType.allTypes.map(
                        (type) => Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: _buildFilterChip(
                            EventType.getDisplayName(type),
                            type,
                            controller.selectedTypeFilter.value,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Status Filter Chips
          Row(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _buildFilterChip(
                        'All Status',
                        'all',
                        controller.selectedStatusFilter.value,
                      ),
                      const SizedBox(width: 8),
                      ...EventStatus.allStatuses.map(
                        (status) => Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: _buildFilterChip(
                            EventStatus.getDisplayName(status),
                            status,
                            controller.selectedStatusFilter.value,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Clear Filters Button
          if (controller.searchQuery.value.isNotEmpty ||
              controller.selectedTypeFilter.value != 'all' ||
              controller.selectedStatusFilter.value != 'all')
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: controller.clearFilters,
                    icon: Icon(Icons.clear_all, size: 16),
                    label: Text('Clear Filters'),
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: AppColor.borderColor),
                      shape: RoundedRectangleBorder(
                        borderRadius: AppRadius.all(8),
                      ),
                    ),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, String value, String selectedValue) {
    final isSelected = selectedValue == value;

    return FilterChip(
      label: Text(
        label,
        style: MyTextTheme.smallBCB.copyWith(
          color: isSelected ? Colors.white : Colors.grey[600],
          fontWeight: isSelected ? FontWeight.w500 : FontWeight.normal,
        ),
      ),
      selected: isSelected,
      onSelected: (selected) {
        final controller = Get.find<EventController>();
        if (value == 'all') {
          if (label.contains('Type')) {
            controller.updateTypeFilter('all');
          } else {
            controller.updateStatusFilter('all');
          }
        } else {
          if (EventType.allTypes.contains(value)) {
            controller.updateTypeFilter(value);
          } else if (EventStatus.allStatuses.contains(value)) {
            controller.updateStatusFilter(value);
          }
        }
      },
      backgroundColor: Colors.grey[100],
      selectedColor: AppColor.primaryColor,
      checkmarkColor: Colors.white,
      side: BorderSide(
        color: isSelected ? AppColor.primaryColor : Colors.grey[300]!,
      ),
    );
  }

  Widget _buildEventsList(EventController controller) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: AppPaddings.symmetric(h: 16),
      itemCount: controller.filteredEvents.length,
      itemBuilder: (context, index) {
        final event = controller.filteredEvents[index];
        return EventCard(
          event: event,
          onEdit: () => _showEditEventDialog(context, controller, event),
          onDelete: () =>
              _showDeleteConfirmationDialog(context, controller, event),
        );
      },
    );
  }

  void _showAddEventDialog(BuildContext context, EventController controller) {
    controller.initializeAddEvent();
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: AppRadius.all(12)),
        child: Container(
          width: MediaQuery.of(context).size.width * 0.9,
          height: MediaQuery.of(context).size.height * 0.8,
          decoration: BoxDecoration(borderRadius: AppRadius.all(12)),
          child: Column(
            children: [
              // Header
              Container(
                padding: AppPaddings.all(16),
                decoration: BoxDecoration(
                  color: AppColor.primaryColor.withOpacity(0.1),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(Icons.add, color: AppColor.primaryColor, size: 20),
                    const SizedBox(width: 8),
                    Text(
                      'Add New Event',
                      style: MyTextTheme.bold(16, AppColor.primaryColor),
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: () => Get.back(),
                      icon: Icon(
                        Icons.close,
                        color: Colors.grey[600],
                        size: 20,
                      ),
                    ),
                  ],
                ),
              ),
              // Form
              const Expanded(child: EventForm(isEditing: false)),
            ],
          ),
        ),
      ),
    );
  }

  void _showEditEventDialog(
    BuildContext context,
    EventController controller,
    EventModel event,
  ) {
    controller.initializeEditEvent(event);
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: AppRadius.all(12)),
        child: Container(
          width: MediaQuery.of(context).size.width * 0.9,
          height: MediaQuery.of(context).size.height * 0.8,
          decoration: BoxDecoration(borderRadius: AppRadius.all(12)),
          child: Column(
            children: [
              // Header
          
             Container(
                padding: AppPaddings.all(16),
                decoration: BoxDecoration(
                  color: AppColor.primaryColor.withOpacity(0.1),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(Icons.edit, color: AppColor.primaryColor, size: 20),
                    const SizedBox(width: 8),
                    Text(
                      'Edit Event',
                      style: MyTextTheme.bold(16, AppColor.primaryColor),
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: () => Get.back(),
                      icon: Icon(
                        Icons.close,
                        color: Colors.grey[600],
                        size: 20,
                      ),
                    ),
                  ],
                ),
              ),
              // Form
              const Expanded(child: EventForm(isEditing: true)),
            ],
          ),
        ),
      ),
    );
  }

  void _showDeleteConfirmationDialog(
    BuildContext context,
    EventController controller,
    EventModel event,
  ) {
    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: AppRadius.all(12)),
        title: Row(
          children: [
            Icon(Icons.warning, color: Colors.red, size: 20),
            const SizedBox(width: 8),
            Text('Delete Event', style: MyTextTheme.bold(16, Colors.red)),
          ],
        ),
        content: Text(
          'Are you sure you want to delete "${event.title}"? This action cannot be undone.',
          style: MyTextTheme.smallBCB.copyWith(color: Colors.grey[700]),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text(
              'Cancel',
              style: MyTextTheme.smallBCB.copyWith(color: Colors.grey[600]),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Get.back();
              controller.deleteEvent(event);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              shape: RoundedRectangleBorder(borderRadius: AppRadius.all(8)),
            ),
            child: Text(
              'Delete',
              style: MyTextTheme.smallBCB.copyWith(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
