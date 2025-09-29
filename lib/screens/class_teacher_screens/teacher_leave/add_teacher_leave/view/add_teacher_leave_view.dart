import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/common/custom_dropdown.dart';
import 'package:venture_edu_pro/app_manager/myButton.dart';
import 'package:venture_edu_pro/app_manager/my_text_field.dart';
import 'package:venture_edu_pro/app_manager/utils/app_color.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import 'package:venture_edu_pro/core/value/dimension.dart';
import 'package:venture_edu_pro/data_modal/get_all_teacher_leave.dart';
import '../../../../../app_manager/my_appbar.dart';
import '../controller/add_teacher_leave_controller.dart';

class AddTeacherLeaveView extends BasePage<AddTeacherLeaveController> {
  const AddTeacherLeaveView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppbar(title: "Leave Application Form"),
      body: SingleChildScrollView(
        child: Padding(
          padding: AppPaddings.all(16),
          child: Form(
            key: controller.formKey.value,
            child: Obx(() {
              if (controller.isLoading) {
                return Center(child: CircularProgressIndicator());
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 16,
                children: [
                  Container(
                    padding: AppPaddings.all(16),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: AppColor.primaryGradient,
                      ),
                      borderRadius: AppRadius.all(12),
                      boxShadow: [
                        BoxShadow(
                          color: AppColor.primaryColor.withValues(alpha: 1),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Apply for Leave",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Spacing.h(8),
                        Text(
                          "Please fill out the form below to apply for leave.",
                          style: TextStyle(color: Colors.white70, fontSize: 14),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    spacing: 10,
                    children: [
                      Expanded(
                        child: MyTextField(
                          controller: controller.fromDateController.value,
                          labelText: "From Date",
                          hintText: "Select start date",
                          maxLine: 1,
                          readOnly: true,
                          onTap: () async {
                            DateTime now = DateTime.now();
                            DateTime today = DateTime(
                              now.year,
                              now.month,
                              now.day,
                            );
                            DateTime? pickedDate = await showDatePicker(
                              context: context,
                              initialDate: today,
                              firstDate: today,
                              lastDate: DateTime(2101),
                            );
                            if (pickedDate != null) {
                              controller.fromDate?.value = pickedDate;
                              controller.fromDateController.value.text =
                                  "${pickedDate.day}-${pickedDate.month}-${pickedDate.year}";
                            }
                          },
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please select a start date';
                            }
                            return null;
                          },
                        ),
                      ),
                      Expanded(
                        child: MyTextField(
                          controller: controller.toDateController.value,
                          labelText: "End Date",
                          hintText: "Select end date",
                          maxLine: 1,
                          readOnly: true,
                          onTap: () async {
                            DateTime now = DateTime.now();
                            DateTime today = DateTime(
                              now.year,
                              now.month,
                              now.day,
                            );
                            DateTime? pickedDate = await showDatePicker(
                              context: context,
                              initialDate: today,
                              firstDate: today,
                              lastDate: DateTime(2101),
                            );
                            if (pickedDate != null) {
                              controller.toDate?.value = pickedDate;
                              controller.toDateController.value.text =
                                  "${pickedDate.day}-${pickedDate.month}-${pickedDate.year}";
                              int totalDays =
                                  controller.toDate!.value
                                      .difference(controller.fromDate!.value)
                                      .inDays +
                                  1;
                              controller.noOfDaysController.value.text =
                                  totalDays.toString();
                            }
                          },
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please select an end date';
                            }
                            return null;
                          },
                        ),
                      ),
                    ],
                  ),

                  Obx(
                    () => CustomDropdown<GetAllTeacherLeaveType>(
                      label: 'Leave Type',

                      value: controller.selectedLeaveType.value,
                      items: controller.leaveTypes.map((leaveType) {
                        return DropdownMenuItem<GetAllTeacherLeaveType>(
                          value: leaveType,
                          child: Text(leaveType.leaveType ?? ''),
                        );
                      }).toList(),
                      onChanged: (value) {
                        controller.selectedLeaveType.value = value;
                        final selectedId = value?.leaveTypeId ?? 0;
                        controller.selectedLeaveTypeId.value = selectedId;
                        controller.selectedLeaveTypeName.value =
                            value?.leaveType ?? '';
                      },
                      isRequired: true,
                      validator: (value) {
                        if (value == null) {
                          return 'Please select a leave type';
                        }
                        return null;
                      },
                      hintText: 'Select a leave type',
                    ),
                  ),

                  MyTextField(
                    controller: controller.noOfDaysController.value,
                    labelText: "No Of Days",
                    hintText: "No Of Days",
                    readOnly: true,
                    maxLine: 1,
                  ),

                  MyTextField(
                    controller: controller.reasonController.value,
                    labelText: "Reason",
                    hintText: "Enter reason",
                    maxLine: 4,
                  ),

                  MyButton(
                    title: "Submit",
                    color: AppColor.primaryColor,
                    onPress: () {
                      controller.submitLeave();
                    },
                  ),
                ],
              );
            }),
          ),
        ),
      ),
    );
  }
}
