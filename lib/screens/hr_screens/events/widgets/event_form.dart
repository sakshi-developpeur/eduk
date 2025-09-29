import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/my_text_field.dart';
import 'package:venture_edu_pro/app_manager/utils/app_color.dart';
import 'package:venture_edu_pro/core/value/dimension.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import '../controllers/event_controller.dart';
import 'event_status_dropdown.dart';
import 'event_type_dropdown.dart';

class EventForm extends StatelessWidget {
  final bool isEditing;

  const EventForm({Key? key, this.isEditing = false}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<EventController>();

    return Obx(() {
      return SingleChildScrollView(
        padding: AppPaddings.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            MyTextField(
              controller: controller.titleController,
              labelText: 'Event Title *',
              hintText: 'Enter event title',
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter event title';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // Event Type
            Obx(
              () => EventTypeDropdown(
                selectedType: controller.selectedType.value,
                onChanged: (value) => controller.selectedType.value = value,
                isRequired: true,
              ),
            ),
            const SizedBox(height: 16),

            // Date and Time Row
            Row(
              children: [
                // Date
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Event Date *',
                        style: MyTextTheme.smallBCB.copyWith(
                          color: AppColor.primaryColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      InkWell(
                        onTap: () => controller.selectDate(context),
                        child: Obx(
                          () => Container(
                            padding: AppPaddings.symmetric(h: 12, v: 12),
                            decoration: BoxDecoration(
                              border: Border.all(color: AppColor.borderColor),
                              borderRadius: AppRadius.all(8),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.calendar_today,
                                  size: 16,
                                  color: Colors.grey[600],
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    controller.selectedDate.value.isEmpty
                                        ? 'Select Date'
                                        : controller.getFormattedDate(
                                            controller.selectedDate.value,
                                          ),
                                    style: MyTextTheme.smallBCB.copyWith(
                                      color:
                                          controller.selectedDate.value.isEmpty
                                          ? Colors.grey[500]
                                          : Colors.black,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),

                // Time
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Event Time *',
                        style: MyTextTheme.smallBCB.copyWith(
                          color: AppColor.primaryColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      InkWell(
                        onTap: () => controller.selectTime(context),
                        child: Container(
                          padding: AppPaddings.symmetric(h: 12, v: 12),
                          decoration: BoxDecoration(
                            border: Border.all(color: AppColor.borderColor),
                            borderRadius: AppRadius.all(8),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.access_time,
                                size: 16,
                                color: Colors.grey[600],
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Obx(
                                  () => Text(
                                    controller.selectedTime.value.isEmpty
                                        ? 'Select Time'
                                        : controller.selectedTime.value,
                                    style: MyTextTheme.smallBCB.copyWith(
                                      color:
                                          controller.selectedTime.value.isEmpty
                                          ? Colors.grey[500]
                                          : Colors.black,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Event Status
            Obx(
              () => EventStatusDropdown(
                selectedStatus: controller.selectedStatus.value,
                onChanged: (value) => controller.selectedStatus.value = value,
                isRequired: true,
              ),
            ),
            const SizedBox(height: 16),

            // Description
            MyTextField(
              controller: controller.descriptionController,
              labelText: 'Event Description *',
              hintText: 'Enter event description',
              maxLine: 4,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter event description';
                }
                return null;
              },
            ),
            const SizedBox(height: 24),

            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Get.back(),
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: AppColor.borderColor),
                      shape: RoundedRectangleBorder(
                        borderRadius: AppRadius.all(8),
                      ),
                      padding: AppPaddings.symmetric(v: 12),
                    ),
                    child: Text(
                      'Cancel',
                      style: MyTextTheme.smallBCB.copyWith(
                        color: Colors.grey[600],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed:
                        controller.isAddingEvent.value ||
                            controller.isUpdatingEvent.value
                        ? null
                        : () {
                            if (isEditing) {
                              controller.updateEvent();
                            } else {
                              controller.addEvent();
                            }
                          },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: AppRadius.all(8),
                      ),
                      padding: AppPaddings.symmetric(v: 12),
                    ),
                    child:
                        controller.isAddingEvent.value ||
                            controller.isUpdatingEvent.value
                        ? SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                Colors.white,
                              ),
                            ),
                          )
                        : Text(
                            isEditing ? 'Update Event' : 'Add Event',
                            style: MyTextTheme.smallBCB.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    });
  }
}
