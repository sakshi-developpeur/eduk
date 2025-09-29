import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import '../../../../core/base/baseController.dart';
import '../../../../data_modal/student_registration_models.dart';
import '../services/student_registration_service.dart';

class StudentRegistrationController extends BaseController {
  final StudentRegistrationService _service = StudentRegistrationService();

  // Form data
  final Rx<StudentRegistrationModel> studentData =
      StudentRegistrationModel().obs;
  final RxInt currentStep = 0.obs;
  final RxBool isFormValid = false.obs;

  // Dropdown data
  final RxList<ClassModel> classes = <ClassModel>[].obs;
  final RxList<SectionModel> sections = <SectionModel>[].obs;
  final RxList<StreamModel> streams = <StreamModel>[].obs;
  final RxList<TransportModel> transportOptions = <TransportModel>[].obs;

  // Selected values
  final Rx<ClassModel?> selectedClass = Rx<ClassModel?>(null);
  final Rx<SectionModel?> selectedSection = Rx<SectionModel?>(null);
  final Rx<StreamModel?> selectedStream = Rx<StreamModel?>(null);
  final Rx<TransportModel?> selectedTransport = Rx<TransportModel?>(null);

  // Form validation
  final RxString firstNameError = ''.obs;
  final RxString lastNameError = ''.obs;
  final RxString emailError = ''.obs;
  final RxString phoneError = ''.obs;
  final RxString aadharError = ''.obs;

  // Document files
  final Rx<File?> studentImg = Rx<File?>(null);
  final Rx<File?> studentAadhar = Rx<File?>(null);
  final Rx<File?> fatherAadhar = Rx<File?>(null);
  final Rx<File?> motherAadhar = Rx<File?>(null);
  final Rx<File?> birthCertificate = Rx<File?>(null);
  final Rx<File?> transferCertificate = Rx<File?>(null);

  // Upload state
  final RxBool isUploading = false.obs;
  final RxInt savedStudentId = 0.obs;

  @override
  void onInit() {
    super.onInit();
    _initializeForm();
    _loadInitialData();
    _validateForm(); // Initial validation
  }

  void _initializeForm() {
    // Set default values
    studentData.value.academicYear = _service.getCurrentAcademicYear();
    studentData.value.studentCode = _service.generateStudentCode();
    studentData.value.admissionNumber = _service.generateAdmissionNumber();
    studentData.value.roles = 'STUDENT';
    studentData.value.isActive = true;
  }

  Future<void> _loadInitialData() async {
    try {
      setLoadingState(true);

      // Load all dropdown data
      final classesData = await _service.getAllClasses();
      final streamsData = await _service.getAllStreams();
      final transportData = await _service.getAllTransport();

      classes.assignAll(classesData);
      streams.assignAll(streamsData);
      transportOptions.assignAll(transportData);
    } catch (e) {
      print('Error loading initial data: $e');
      showErrorMessage(message: 'Failed to load form data');
    } finally {
      setLoadingState(false);
    }
  }

  Future<void> loadSectionsForClass(int classId) async {
    try {
      setLoadingState(true);
      final sectionsData = await _service.getSectionsByClassId(classId);
      sections.assignAll(sectionsData);
      selectedSection.value = null; // Reset selection
    } catch (e) {
      print('Error loading sections: $e');
      showErrorMessage(message: 'Failed to load sections');
    } finally {
      setLoadingState(false);
    }
  }

  void selectClass(ClassModel? classModel) {
    selectedClass.value = classModel;
    if (classModel != null) {
      studentData.value.classId = classModel.classId;
      studentData.value.className = classModel.className;
      loadSectionsForClass(classModel.classId);
    }
    _triggerStudentDataUpdate();
  }

  void selectSection(SectionModel? sectionModel) {
    selectedSection.value = sectionModel;
    if (sectionModel != null) {
      studentData.value.sectionId = sectionModel.sectionId;
      studentData.value.sectionName = sectionModel.sectionName;
    }
    _triggerStudentDataUpdate();
  }

  void selectStream(StreamModel? streamModel) {
    selectedStream.value = streamModel;
    if (streamModel != null) {
      studentData.value.group = streamModel.streamName;
    }
    _triggerStudentDataUpdate();
  }

  void selectTransport(TransportModel? transportModel) {
    selectedTransport.value = transportModel;
    if (transportModel != null) {
      studentData.value.transportId = transportModel.transportId;
      studentData.value.transportRoute = transportModel.route;
      studentData.value.amount = transportModel.amount;
      studentData.value.busNo = transportModel.busNo ?? '';
      studentData.value.driverName = transportModel.driverName ?? '';
      studentData.value.driverContact = transportModel.driverContact ?? '';
      studentData.value.transportRequired = true;
    } else {
      studentData.value.transportRequired = false;
      studentData.value.transportId = 0;
      studentData.value.transportRoute = '';
      studentData.value.amount = 0.0;
      studentData.value.busNo = '';
      studentData.value.driverName = '';
      studentData.value.driverContact = '';
    }
    _triggerStudentDataUpdate();
  }

  void updateFirstName(String value) {
    studentData.value.firstName = value;
    _validateFirstName(value);
    _triggerStudentDataUpdate();
  }

  void updateLastName(String value) {
    studentData.value.lastName = value;
    _validateLastName(value);
    _triggerStudentDataUpdate();
  }

  void updateEmail(String value) {
    studentData.value.email = value;
    _validateEmail(value);
    _triggerStudentDataUpdate();
  }

  void updatePhone(String value) {
    studentData.value.mobileNumber = value;
    _validatePhone(value);
    _triggerStudentDataUpdate();
  }

  void updateAadhar(String value) {
    studentData.value.aadharNumber = value;
    _validateAadhar(value);
    _triggerStudentDataUpdate();
  }

  void updateGender(String value) {
    studentData.value.gender = value;
    _triggerStudentDataUpdate();
  }

  void updateDOB(String value) {
    studentData.value.dob = value;
    _triggerStudentDataUpdate();
  }

  void _triggerStudentDataUpdate() {
    studentData.refresh();
    _validateForm();
    // Force update the reactive variable
    isFormValid.refresh();
  }

  void updateFatherName(String value) {
    studentData.value.fatherName = value;
    _triggerStudentDataUpdate();
  }

  void updateFatherContact(String value) {
    studentData.value.fatherContact = value;
    _triggerStudentDataUpdate();
  }

  void updateMotherName(String value) {
    studentData.value.motherName = value;
    _triggerStudentDataUpdate();
  }

  void updateMotherContact(String value) {
    studentData.value.motherContact = value;
    _triggerStudentDataUpdate();
  }

  void updateCurrentAddress(
    String street,
    String city,
    String state,
    String pincode,
  ) {
    studentData.value.currentStreet = street;
    studentData.value.currentCity = city;
    studentData.value.currentState = state;
    studentData.value.currentPincode = pincode;
    _triggerStudentDataUpdate();
  }

  void updatePermanentAddress(
    String street,
    String city,
    String state,
    String pincode,
  ) {
    studentData.value.permanentStreet = street;
    studentData.value.permanentCity = city;
    studentData.value.permanentState = state;
    studentData.value.permanentPincode = pincode;
    _triggerStudentDataUpdate();
  }

  void toggleSameAsCurrentAddress(bool value) {
    studentData.value.sameAsCurrentAddress = value;
    if (value) {
      studentData.value.permanentStreet = studentData.value.currentStreet;
      studentData.value.permanentCity = studentData.value.currentCity;
      studentData.value.permanentState = studentData.value.currentState;
      studentData.value.permanentPincode = studentData.value.currentPincode;
      studentData.value.permanentCountry = studentData.value.currentCountry;
    }
    _triggerStudentDataUpdate();
  }

  void toggleTransportRequired(bool value) {
    studentData.value.transportRequired = value;
    if (!value) {
      selectedTransport.value = null;
      studentData.value.transportId = 0;
      studentData.value.transportRoute = '';
      studentData.value.amount = 0.0;
    }
    _triggerStudentDataUpdate();
  }

  void toggleHostelRequired(bool value) {
    studentData.value.hostelRequired = value;
    if (!value) {
      studentData.value.hostelFees = 0.0;
    }
    _triggerStudentDataUpdate();
  }

  void nextStep() {
    if (currentStep.value < 5) {
      currentStep.value++;
      _validateForm(); // Validate the new step
    }
  }

  void previousStep() {
    if (currentStep.value > 0) {
      currentStep.value--;
      _validateForm(); // Validate the new step
    }
  }

  void goToStep(int step) {
    if (step >= 0 && step <= 5) {
      currentStep.value = step;
      _validateForm(); // Validate the new step
    }
  }

  Future<void> submitRegistration() async {
    try {
      if (!studentData.value.isFormValid) {
        showErrorMessage(message: 'Please fill all required fields');
        return;
      }

      setLoadingState(true);

      final response = await _service.saveStudent(studentData.value);

      if (response != null) {
        // Extract student ID from response
        final studentId = response['data']?['id'] ?? response['id'] ?? 0;
        savedStudentId.value = studentId;

        if (studentId > 0) {
          // Move to document upload step
          currentStep.value = 5; // Document upload step
          update();
        } else {
          showErrorMessage(
            message: 'Failed to get student ID from registration response',
          );
        }
      } else {
        showErrorMessage(message: 'Failed to register student');
      }
    } catch (e) {
      print('Error submitting registration: $e');
      showErrorMessage(message: 'Failed to register student');
    } finally {
      setLoadingState(false);
    }
  }

  Future<void> uploadDocuments() async {
    try {
      isUploading.value = true;

      final success = await _service.uploadStudentDocuments(
        studentId: savedStudentId.value,
        studentImg: studentImg.value,
        studentAadhar: studentAadhar.value,
        fatherAadhar: fatherAadhar.value,
        motherAadhar: motherAadhar.value,
        birthCertificate: birthCertificate.value,
        transferCertificate: transferCertificate.value,
      );

      if (success) {
        showSuccessMessage(
          message: 'Student registration and documents uploaded successfully!',
        );
        Get.back();
      } else {
        showErrorMessage(
          message: 'Failed to upload documents. Please try again.',
        );
      }
    } catch (e) {
      print('Error uploading documents: $e');
      showErrorMessage(message: 'An error occurred while uploading documents');
    } finally {
      isUploading.value = false;
    }
  }

  void _validateFirstName(String value) {
    if (value.isEmpty) {
      firstNameError.value = 'First name is required';
    } else if (value.length < 2) {
      firstNameError.value = 'First name must be at least 2 characters';
    } else {
      firstNameError.value = '';
    }
  }

  void _validateLastName(String value) {
    if (value.isEmpty) {
      lastNameError.value = 'Last name is required';
    } else if (value.length < 2) {
      lastNameError.value = 'Last name must be at least 2 characters';
    } else {
      lastNameError.value = '';
    }
  }

  void _validateEmail(String value) {
    if (value.isEmpty) {
      emailError.value = 'Email is required';
    } else if (!_service.isValidEmail(value)) {
      emailError.value = 'Please enter a valid email';
    } else {
      emailError.value = '';
    }
  }

  void _validatePhone(String value) {
    if (value.isEmpty) {
      phoneError.value = 'Phone number is required';
    } else if (!_service.isValidPhone(value)) {
      phoneError.value = 'Please enter a valid 10-digit phone number';
    } else {
      phoneError.value = '';
    }
  }

  void _validateAadhar(String value) {
    if (value.isNotEmpty && !_service.isValidAadhar(value)) {
      aadharError.value = 'Please enter a valid 12-digit Aadhar number';
    } else {
      aadharError.value = '';
    }
  }

  // Document management methods
  void setDocumentFile(String documentType, File file) {
    switch (documentType) {
      case 'studentImg':
        studentImg.value = file;
        break;
      case 'studentAadhar':
        studentAadhar.value = file;
        break;
      case 'fatherAadhar':
        fatherAadhar.value = file;
        break;
      case 'motherAadhar':
        motherAadhar.value = file;
        break;
      case 'birthCertificate':
        birthCertificate.value = file;
        break;
      case 'transferCertificate':
        transferCertificate.value = file;
        break;
    }
  }

  void removeDocumentFile(String filePath) {
    if (studentImg.value?.path == filePath) {
      studentImg.value = null;
    } else if (studentAadhar.value?.path == filePath) {
      studentAadhar.value = null;
    } else if (fatherAadhar.value?.path == filePath) {
      fatherAadhar.value = null;
    } else if (motherAadhar.value?.path == filePath) {
      motherAadhar.value = null;
    } else if (birthCertificate.value?.path == filePath) {
      birthCertificate.value = null;
    } else if (transferCertificate.value?.path == filePath) {
      transferCertificate.value = null;
    }
  }

  void _validateForm() {
    final formValid = _isCurrentStepValid();

    // Debug logging to see what's missing
    if (kDebugMode) {
      print('=== Form Validation Debug ===');
      print('Current Step: ${currentStep.value}');
      print(
        'firstName: "${studentData.value.firstName}" (${studentData.value.firstName.isNotEmpty})',
      );
      print(
        'lastName: "${studentData.value.lastName}" (${studentData.value.lastName.isNotEmpty})',
      );
      print(
        'gender: "${studentData.value.gender}" (${studentData.value.gender.isNotEmpty})',
      );
      print(
        'dob: "${studentData.value.dob}" (${studentData.value.dob.isNotEmpty})',
      );
      print(
        'classId: ${studentData.value.classId} (${studentData.value.classId > 0})',
      );
      print(
        'sectionId: ${studentData.value.sectionId} (${studentData.value.sectionId > 0})',
      );
      print(
        'mobileNumber: "${studentData.value.mobileNumber}" (${studentData.value.mobileNumber.isNotEmpty})',
      );
      print(
        'fatherName: "${studentData.value.fatherName}" (${studentData.value.fatherName.isNotEmpty})',
      );
      print(
        'fatherContact: "${studentData.value.fatherContact}" (${studentData.value.fatherContact.isNotEmpty})',
      );
      print(
        'motherName: "${studentData.value.motherName}" (${studentData.value.motherName.isNotEmpty})',
      );
      print(
        'motherContact: "${studentData.value.motherContact}" (${studentData.value.motherContact.isNotEmpty})',
      );
      print('isFormValid: $formValid');
      print('============================');
    }

    isFormValid.value = formValid;
  }

  bool _isCurrentStepValid() {
    switch (currentStep.value) {
      case 0: // Personal Info
        return studentData.value.firstName.isNotEmpty &&
            studentData.value.lastName.isNotEmpty &&
            studentData.value.gender.isNotEmpty &&
            studentData.value.dob.isNotEmpty;

      case 1: // Academic Details
        return studentData.value.classId > 0 && studentData.value.sectionId > 0;

      case 2: // Contact Info
        return studentData.value.mobileNumber.isNotEmpty &&
            studentData.value.fatherName.isNotEmpty &&
            studentData.value.fatherContact.isNotEmpty &&
            studentData.value.motherName.isNotEmpty &&
            studentData.value.motherContact.isNotEmpty;

      case 3: // Additional Details
        return true; // This step is mostly optional fields

      case 4: // Review
        return studentData
            .value
            .isFormValid; // Check all fields for final submission

      case 5: // Document Upload
        return true; // Document upload is optional

      default:
        return false;
    }
  }

  // Getters for UI
  List<String> get genderOptions => ['Male', 'Female', 'Other'];
  List<String> get bloodGroupOptions => [
    'A+',
    'A-',
    'B+',
    'B-',
    'AB+',
    'AB-',
    'O+',
    'O-',
  ];
  List<String> get religionOptions => [
    'Hindu',
    'Muslim',
    'Christian',
    'Sikh',
    'Buddhist',
    'Jain',
    'Other',
  ];

  String get currentStepTitle {
    switch (currentStep.value) {
      case 0:
        return 'Personal Information';
      case 1:
        return 'Academic Details';
      case 2:
        return 'Contact Information';
      case 3:
        return 'Additional Details';
      case 4:
        return 'Review & Submit';
      case 5:
        return 'Document Upload';
      default:
        return 'Student Registration';
    }
  }

  double get progressValue => (currentStep.value + 1) / 6;
}
