import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/common/custom_dropdown.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import 'package:venture_edu_pro/app_manager/my_text_field.dart';
import 'package:venture_edu_pro/app_manager/utils/app_color.dart';
import 'package:venture_edu_pro/core/value/dimension.dart';
import 'package:venture_edu_pro/data_modal/vendor_models.dart';
import 'package:venture_edu_pro/screens/hr_screens/vendors/add_vendor/controllers/add_vendor_controller.dart';

class BusManagementSection extends StatelessWidget {
  final AddVendorController controller;

  const BusManagementSection({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section header with toggle
          Row(
            children: [
              Icon(Icons.directions_bus, color: Colors.blue, size: 20),
              Spacing.w(8),
              Text(
                'Bus Management',
                style: MyTextTheme.bold(16, Colors.black87),
              ),
              const Spacer(),
              Switch(
                value: controller.formData.value.enableBusManagement,
                onChanged: controller.updateBusManagement,
                trackColor: WidgetStateProperty.all(AppColor.primaryColor),
                activeColor: Colors.white,
              ),
            ],
          ),

          Obx(() {
            if (controller.formData.value.enableBusManagement) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Spacing.h(16),

                  // Add bus button
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      ElevatedButton.icon(
                        onPressed: controller.addBus,
                        icon: const Icon(Icons.add, size: 16),
                        label: const Text('Add Bus'),
                      ),
                    ],
                  ),

                  Spacing.h(16),

                  // Bus list
                  ...controller.formData.value.buses.asMap().entries.map((
                    entry,
                  ) {
                    final index = entry.key;
                    final bus = entry.value;

                    return Container(
                      margin: AppPaddings.only(bottom: 16),
                      padding: AppPaddings.all(16),
                      decoration: BoxDecoration(
                        color: Colors.grey[50],
                        borderRadius: AppRadius.all(8),
                        border: Border.all(color: Colors.grey[300]!),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Bus header
                          Row(
                            children: [
                              Text(
                                'Bus ${index + 1}',
                                style: MyTextTheme.bold(14, Colors.black87),
                              ),
                              const Spacer(),
                              IconButton(
                                onPressed: () => controller.removeBus(index),
                                icon: const Icon(
                                  Icons.delete,
                                  color: Colors.red,
                                  size: 20,
                                ),
                                tooltip: 'Remove Bus',
                              ),
                            ],
                          ),

                          Spacing.h(12),

                          // Bus form fields
                          Row(
                            children: [
                              Expanded(
                                child: MyTextField(
                                  controller:
                                      controller.getBusController(
                                        index,
                                        'busNo',
                                      ) ??
                                      TextEditingController(text: bus.busNo),
                                  labelText: 'Bus Number *',
                                  hintText: 'e.g., UP21-9090',
                                  onChanged: (value) {
                                    print(
                                      'Bus No onChanged called with value: $value',
                                    );
                                    controller.updateBusField(
                                      index,
                                      'busNo',
                                      value,
                                    );
                                  },
                                ),
                              ),
                              Spacing.w(12),
                              Expanded(
                                child: Builder(
                                  builder: (context) {
                                    // Create items list once to avoid duplicates
                                    final busTypeItems = BusType.types
                                        .map(
                                          (type) => DropdownMenuItem<String>(
                                            value: type,
                                            child: Text(type),
                                          ),
                                        )
                                        .toList();

                                    // Debug logging
                                    print(
                                      'Bus type items count: ${busTypeItems.length}',
                                    );
                                    print(
                                      'Bus type values: ${busTypeItems.map((item) => item.value).toList()}',
                                    );

                                    // Check if the current value exists in the items
                                    final currentValue = bus.busType;
                                    final validValue =
                                        currentValue.isNotEmpty &&
                                            busTypeItems.any(
                                              (item) =>
                                                  item.value == currentValue,
                                            )
                                        ? currentValue
                                        : null;

                                    // Debug logging for edit scenario
                                    print(
                                      'Current bus type value: "$currentValue"',
                                    );
                                    print(
                                      'Valid bus type value: "$validValue"',
                                    );
                                    print(
                                      'Is current bus type in items: ${busTypeItems.any((item) => item.value == currentValue)}',
                                    );

                                    return CustomDropdown<String>(
                                      label: 'Bus Type *',
                                      value: validValue,
                                      items: busTypeItems,
                                      onChanged: (value) =>
                                          controller.updateBusField(
                                            index,
                                            'busType',
                                            value ?? '',
                                          ),
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),

                          Spacing.h(12),

                          Row(
                            children: [
                              Expanded(
                                child: MyTextField(
                                  controller:
                                      controller.getBusController(
                                        index,
                                        'noOfSeats',
                                      ) ??
                                      TextEditingController(
                                        text: bus.noOfSeats.toString(),
                                      ),
                                  labelText: 'Number of Seats *',
                                  hintText: 'e.g., 40',
                                  keyboardType: TextInputType.number,
                                  onChanged: (value) {
                                    print(
                                      'No of Seats onChanged called with value: $value',
                                    );
                                    controller.updateBusField(
                                      index,
                                      'noOfSeats',
                                      value,
                                    );
                                  },
                                ),
                              ),
                              Spacing.w(12),
                              Expanded(
                                child: MyTextField(
                                  controller:
                                      controller.getBusController(
                                        index,
                                        'registrationNo',
                                      ) ??
                                      TextEditingController(
                                        text: bus.registrationNo,
                                      ),
                                  labelText: 'Registration Number',
                                  hintText: 'e.g., 101',
                                  onChanged: (value) =>
                                      controller.updateBusField(
                                        index,
                                        'registrationNo',
                                        value,
                                      ),
                                ),
                              ),
                            ],
                          ),

                          Spacing.h(12),

                          Row(
                            children: [
                              Expanded(
                                child: MyTextField(
                                  controller:
                                      controller.getBusController(
                                        index,
                                        'licenseNo',
                                      ) ??
                                      TextEditingController(
                                        text: bus.licenseNo,
                                      ),
                                  labelText: 'License Number',
                                  hintText: 'e.g., 8908',
                                  onChanged: (value) =>
                                      controller.updateBusField(
                                        index,
                                        'licenseNo',
                                        value,
                                      ),
                                ),
                              ),
                              Spacing.w(12),
                              Expanded(
                                child: MyTextField(
                                  controller:
                                      controller.getBusController(
                                        index,
                                        'contactNumber',
                                      ) ??
                                      TextEditingController(
                                        text: bus.contactNumber,
                                      ),
                                  labelText: 'Contact Number',
                                  hintText: 'e.g., 8908808908',
                                  keyboardType: TextInputType.phone,
                                  onChanged: (value) =>
                                      controller.updateBusField(
                                        index,
                                        'contactNumber',
                                        value,
                                      ),
                                ),
                              ),
                            ],
                          ),

                          Spacing.h(12),

                          MyTextField(
                            controller:
                                controller.getBusController(
                                  index,
                                  'driverName',
                                ) ??
                                TextEditingController(text: bus.driverName),
                            labelText: 'Driver Name *',
                            hintText: 'Enter driver name',
                            onChanged: (value) {
                              print(
                                'Driver Name onChanged called with value: $value',
                              );
                              controller.updateBusField(
                                index,
                                'driverName',
                                value,
                              );
                            },
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ],
              );
            } else {
              return const SizedBox.shrink();
            }
          }),
        ],
      ),
    );
  }
}
