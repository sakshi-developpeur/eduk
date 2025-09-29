import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/user_data.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import 'package:venture_edu_pro/data_modal/get_all_teacher_leave.dart';
import 'package:venture_edu_pro/screens/class_teacher_screens/teacher_leave/add_teacher_leave/service/add_teacher_service.dart';

class AddTeacherLeaveController extends BaseController {
  Rx<GlobalKey<FormState>> formKey = GlobalKey<FormState>().obs;
  final AddTeacherLeaveService _addTeacherLeaveService =
      AddTeacherLeaveService();

  // Add your form field controllers and variables here
  final Rx<TextEditingController> reasonController =
      TextEditingController().obs;
  final Rx<TextEditingController> fromDateController =
      TextEditingController().obs;
  final Rx<TextEditingController> toDateController =
      TextEditingController().obs;
  final Rx<TextEditingController> noOfDaysController =
      TextEditingController().obs;
  RxList<GetAllTeacherLeaveType> leaveTypes = <GetAllTeacherLeaveType>[].obs;
  final selectedLeaveType = Rxn<GetAllTeacherLeaveType>();
  RxInt selectedLeaveTypeId = 0.obs;
  RxString selectedLeaveTypeName = ''.obs;
  final Rx<DateTime>? fromDate = Rx<DateTime>(DateTime.now());
  final Rx<DateTime>? toDate = Rx<DateTime>(DateTime.now());
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    fetchLeaveTypes();
  }

  @override
  void onClose() {
    reasonController.value.dispose();
    fromDateController.value.dispose();
    toDateController.value.dispose();
    noOfDaysController.value.dispose();
    super.onClose();
  }

  Future<void> fetchLeaveTypes() async {
    try {
      setLoadingState(true);
      leaveTypes.value = await _addTeacherLeaveService.getAllleaveType();
    } catch (e) {
      print('Error fetching leave types: $e');
    } finally {
      setLoadingState(false);
    }
  }

  // void submitLeave() async {
  //   try {
  //     ProgressDialogue().show();
  //     await _submitLeave();
  //   } catch (e) {
  //     print('Error submitting leave: $e');
  //   } finally {
  //     ProgressDialogue().hide();
  //   }
  // }

  Future<void> submitLeave() async {
    if (formKey.value.currentState!.validate()) {
      try {
        setLoadingState(true);
        Map<String, dynamic> leaveData = {
          "leaveId": 0,
          "teacherId": UserData().getTeacherProfileData.teacherId ?? 0,
          "status": "Pending",
          "fromDate": fromDate?.value.toIso8601String().split('T').first ?? '',
          "toDate": toDate?.value.toIso8601String().split('T').first ?? '',
          "noOfDays": noOfDaysController.value.text,
          "teacherName": UserData().getTeacherProfileData.firstName ?? '',
          "reason": reasonController.value.text,
          "leaveType": selectedLeaveTypeName.value,
          "requestDate": DateTime.now().toIso8601String().split('T').first,
          "leaveTypeId": selectedLeaveTypeId.value,
        };

        var success = await _addTeacherLeaveService.addTeacherLeave(leaveData);

        if (success) {
          Get.back(result: true);
          showSuccessMessage(message: 'Leave submitted successfully');
        } else {
          showErrorMessage(message: 'Failed to submit leave');
        }
      } catch (e) {
        showErrorMessage(message: 'Something went wrong. Please try again.');
        print('Error submitting leave: $e');
      } finally {
        setLoadingState(false);
      }
    }
  }
}
