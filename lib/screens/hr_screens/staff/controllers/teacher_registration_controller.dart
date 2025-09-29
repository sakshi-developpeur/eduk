import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:venture_edu_pro/core/routes/app_routes.dart';
import '../../../../core/base/baseController.dart';
import '../../../../data_modal/teacher_models.dart';
import '../services/staff_service.dart';

class TeacherRegistrationController extends BaseController {
  final StaffService _staffService = StaffService();

  // Form data
  final Rx<TeacherFormData> formData = TeacherFormData().obs;
  final RxBool isFormValid = false.obs;
  final RxBool isEditMode = false.obs;

  // TextEditingControllers for stable text field management
  late TextEditingController firstNameController;
  late TextEditingController middleNameController;
  late TextEditingController lastNameController;
  late TextEditingController dobController;
  late TextEditingController contactController;
  late TextEditingController fatherNameController;
  late TextEditingController motherNameController;
  late TextEditingController specializationController;
  late TextEditingController teachingExperienceController;
  late TextEditingController skillsController;
  late TextEditingController majorSubjectController;
  late TextEditingController minorSubjectController;
  late TextEditingController allergicController;
  late TextEditingController basicSalaryController;
  late TextEditingController allowanceController;
  late TextEditingController classNameController;
  late TextEditingController sectionNameController;
  late TextEditingController monthlyPaidLeaveQuotaController;
  late TextEditingController bankNameController;
  late TextEditingController accountNumberController;
  late TextEditingController ifscCodeController;
  late TextEditingController emailController;
  late TextEditingController passwordController;
  late TextEditingController statusController;

  // Dropdown options
  final List<String> titleOptions = ['Mr', 'Mrs', 'Miss', 'Dr', 'Prof'];
  final List<String> genderOptions = ['Male', 'Female', 'Other'];
  final List<String> bloodGroupOptions = [
    'A+',
    'A-',
    'B+',
    'B-',
    'AB+',
    'AB-',
    'O+',
    'O-',
  ];
  final List<String> maritalStatusOptions = [
    'Single',
    'Married',
    'Divorced',
    'Widowed',
  ];
  final List<String> nationalityOptions = ['Indian', 'Other'];
  final List<String> degreeOptions = [
    'B.Tech',
    'M.Tech',
    'B.Sc',
    'M.Sc',
    'B.A',
    'M.A',
    'B.Ed',
    'M.Ed',
    'Ph.D',
    'Mbbs', // Changed from MBBS to match API data
    'bcom',
    'M.Sc. in Physics',
    'Other',
  ];
  final List<String> yesNoOptions = ['Yes', 'No'];
  final List<String> roleOptions = ['Teacher', 'CLASSTEACHER', 'MANAGEMENT'];

  TeacherModel? teacherToEdit;

  @override
  void onInit() {
    super.onInit();
    _initializeControllers();
    _validateDropdownOptions();
    _validateForm();
    if (Get.arguments != null) {
      print('DEBUG: Teacher to edit: ${Get.arguments}');
      teacherToEdit = Get.arguments;
      setFormDataForEdit(teacherToEdit ?? TeacherModel());
    }
  }

  /// Initialize TextEditingControllers
  void _initializeControllers() {
    firstNameController = TextEditingController();
    middleNameController = TextEditingController();
    lastNameController = TextEditingController();
    dobController = TextEditingController();
    contactController = TextEditingController();
    fatherNameController = TextEditingController();
    motherNameController = TextEditingController();
    specializationController = TextEditingController();
    teachingExperienceController = TextEditingController();
    skillsController = TextEditingController();
    majorSubjectController = TextEditingController();
    minorSubjectController = TextEditingController();
    allergicController = TextEditingController();
    basicSalaryController = TextEditingController();
    allowanceController = TextEditingController();
    classNameController = TextEditingController();
    sectionNameController = TextEditingController();
    monthlyPaidLeaveQuotaController = TextEditingController();
    bankNameController = TextEditingController();
    accountNumberController = TextEditingController();
    ifscCodeController = TextEditingController();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    statusController = TextEditingController();

    // Listen to form data changes and update controllers
    ever(formData, (TeacherFormData data) {
      _updateControllersFromFormData(data);
    });

    // Listen to text controller changes and update form data
    _setupControllerListeners();
  }

  /// Setup listeners for text controllers
  void _setupControllerListeners() {
    firstNameController.addListener(
      () => updateFormField('firstName', firstNameController.text),
    );
    middleNameController.addListener(
      () => updateFormField('middleName', middleNameController.text),
    );
    lastNameController.addListener(
      () => updateFormField('lastName', lastNameController.text),
    );
    dobController.addListener(() => updateFormField('dob', dobController.text));
    contactController.addListener(
      () => updateFormField('contact', contactController.text),
    );
    fatherNameController.addListener(
      () => updateFormField('fatherName', fatherNameController.text),
    );
    motherNameController.addListener(
      () => updateFormField('motherName', motherNameController.text),
    );
    specializationController.addListener(
      () => updateFormField('specialization', specializationController.text),
    );
    teachingExperienceController.addListener(
      () => updateFormField(
        'teachingExperience',
        teachingExperienceController.text,
      ),
    );
    skillsController.addListener(
      () => updateFormField('skills', skillsController.text),
    );
    majorSubjectController.addListener(
      () => updateFormField('majorSubject', majorSubjectController.text),
    );
    minorSubjectController.addListener(
      () => updateFormField('minorSubject', minorSubjectController.text),
    );
    allergicController.addListener(
      () => updateFormField('allergic', allergicController.text),
    );
    basicSalaryController.addListener(
      () => updateFormField('basicSalary', basicSalaryController.text),
    );
    allowanceController.addListener(
      () => updateFormField('allowance', allowanceController.text),
    );
    classNameController.addListener(
      () => updateFormField('className', classNameController.text),
    );
    sectionNameController.addListener(
      () => updateFormField('sectionName', sectionNameController.text),
    );
    monthlyPaidLeaveQuotaController.addListener(
      () => updateFormField(
        'monthlyPaidLeaveQuota',
        monthlyPaidLeaveQuotaController.text,
      ),
    );
    bankNameController.addListener(
      () => updateFormField('bankName', bankNameController.text),
    );
    accountNumberController.addListener(
      () => updateFormField('accountNumber', accountNumberController.text),
    );
    ifscCodeController.addListener(
      () => updateFormField('ifscCode', ifscCodeController.text),
    );
    emailController.addListener(
      () => updateFormField('email', emailController.text),
    );
    passwordController.addListener(
      () => updateFormField('password', passwordController.text),
    );
    statusController.addListener(
      () => updateFormField('status', statusController.text),
    );
  }

  /// Update controllers from form data
  void _updateControllersFromFormData(TeacherFormData data) {
    firstNameController.text = data.firstName;
    middleNameController.text = data.middleName;
    lastNameController.text = data.lastName;
    dobController.text = data.dob;
    contactController.text = data.contact;
    fatherNameController.text = data.fatherName;
    motherNameController.text = data.motherName;
    specializationController.text = data.specialization;
    teachingExperienceController.text = data.teachingExperience;
    skillsController.text = data.skills;
    majorSubjectController.text = data.majorSubject;
    minorSubjectController.text = data.minorSubject;
    allergicController.text = data.allergic;
    basicSalaryController.text = data.basicSalary.toString();
    allowanceController.text = data.allowance.toString();
    classNameController.text = data.className;
    sectionNameController.text = data.sectionName;
    monthlyPaidLeaveQuotaController.text = data.monthlyPaidLeaveQuota
        .toString();
    bankNameController.text = data.bankName;
    accountNumberController.text = data.accountNumber.toString();
    ifscCodeController.text = data.ifscCode;
    emailController.text = data.email;
    passwordController.text = data.password;
    statusController.text = data.status;

    // Move cursor to end of text for better UX
    WidgetsBinding.instance.addPostFrameCallback((_) {
      firstNameController.selection = TextSelection.collapsed(
        offset: firstNameController.text.length,
      );
      lastNameController.selection = TextSelection.collapsed(
        offset: lastNameController.text.length,
      );
      contactController.selection = TextSelection.collapsed(
        offset: contactController.text.length,
      );
      emailController.selection = TextSelection.collapsed(
        offset: emailController.text.length,
      );
    });
  }

  @override
  void onClose() {
    // Dispose controllers
    firstNameController.dispose();
    middleNameController.dispose();
    lastNameController.dispose();
    dobController.dispose();
    contactController.dispose();
    fatherNameController.dispose();
    motherNameController.dispose();
    specializationController.dispose();
    teachingExperienceController.dispose();
    skillsController.dispose();
    majorSubjectController.dispose();
    minorSubjectController.dispose();
    allergicController.dispose();
    basicSalaryController.dispose();
    allowanceController.dispose();
    classNameController.dispose();
    sectionNameController.dispose();
    monthlyPaidLeaveQuotaController.dispose();
    bankNameController.dispose();
    accountNumberController.dispose();
    ifscCodeController.dispose();
    emailController.dispose();
    passwordController.dispose();
    statusController.dispose();
    super.onClose();
  }

  /// Update form field
  void updateFormField(String field, dynamic value) {
    switch (field) {
      case 'title':
        formData.value.title = value;
        break;
      case 'firstName':
        formData.value.firstName = value;
        break;
      case 'middleName':
        formData.value.middleName = value;
        break;
      case 'lastName':
        formData.value.lastName = value;
        break;
      case 'dob':
        formData.value.dob = value;
        break;
      case 'gender':
        formData.value.gender = value;
        break;
      case 'bloodGroup':
        formData.value.bloodGroup = value;
        break;
      case 'maritalStatus':
        formData.value.maritalStatus = value;
        break;
      case 'nationality':
        formData.value.nationality = value;
        break;
      case 'fatherName':
        formData.value.fatherName = value;
        break;
      case 'motherName':
        formData.value.motherName = value;
        break;
      case 'contact':
        formData.value.contact = value;
        break;
      case 'highestDegree':
        formData.value.highestDegree = value;
        break;
      case 'specialization':
        formData.value.specialization = value;
        break;
      case 'teachingExperience':
        formData.value.teachingExperience = value;
        break;
      case 'skills':
        formData.value.skills = value;
        break;
      case 'majorSubject':
        formData.value.majorSubject = value;
        break;
      case 'minorSubject':
        formData.value.minorSubject = value;
        break;
      case 'disabled':
        formData.value.disabled = value;
        break;
      case 'allergic':
        formData.value.allergic = value;
        break;
      case 'anyMeditationRegularly':
        formData.value.anyMeditationRegularly = value;
        break;
      case 'basicSalary':
        formData.value.basicSalary = int.tryParse(value.toString()) ?? 0;
        break;
      case 'allowance':
        formData.value.allowance = int.tryParse(value.toString()) ?? 0;
        break;
      case 'classId':
        formData.value.classId = int.tryParse(value.toString()) ?? 0;
        break;
      case 'sectionId':
        formData.value.sectionId = int.tryParse(value.toString()) ?? 0;
        break;
      case 'className':
        formData.value.className = value;
        break;
      case 'sectionName':
        formData.value.sectionName = value;
        break;
      case 'bankName':
        formData.value.bankName = value;
        break;
      case 'accountNumber':
        formData.value.accountNumber = int.tryParse(value.toString()) ?? 0;
        break;
      case 'monthlyPaidLeaveQuota':
        formData.value.monthlyPaidLeaveQuota =
            int.tryParse(value.toString()) ?? 0;
        break;
      case 'active':
        formData.value.active = value;
        break;
      case 'status':
        formData.value.status = value;
        break;
      case 'email':
        formData.value.email = value;
        break;
      case 'password':
        formData.value.password = value;
        break;
      case 'roles':
        formData.value.roles = value is List<String>
            ? value
            : [value.toString()];
        break;
      case 'ifscCode':
        formData.value.ifscCode = value;
        break;
    }
    _validateForm();
  }

  /// Sync TextEditingControllers with form data
  void _syncControllersToFormData() {
    formData.value.firstName = firstNameController.text;
    formData.value.middleName = middleNameController.text;
    formData.value.lastName = lastNameController.text;
    formData.value.dob = dobController.text;
    formData.value.contact = contactController.text;
    formData.value.fatherName = fatherNameController.text;
    formData.value.motherName = motherNameController.text;
    formData.value.specialization = specializationController.text;
    formData.value.teachingExperience = teachingExperienceController.text;
    formData.value.skills = skillsController.text;
    formData.value.majorSubject = majorSubjectController.text;
    formData.value.minorSubject = minorSubjectController.text;
    formData.value.allergic = allergicController.text;
    formData.value.basicSalary = int.tryParse(basicSalaryController.text) ?? 0;
    formData.value.allowance = int.tryParse(allowanceController.text) ?? 0;
    formData.value.className = classNameController.text;
    formData.value.sectionName = sectionNameController.text;
    formData.value.monthlyPaidLeaveQuota =
        int.tryParse(monthlyPaidLeaveQuotaController.text) ?? 0;
    formData.value.bankName = bankNameController.text;
    formData.value.accountNumber =
        int.tryParse(accountNumberController.text) ?? 0;
    formData.value.ifscCode = ifscCodeController.text;
    formData.value.email = emailController.text;
    formData.value.password = passwordController.text;
    formData.value.status = statusController.text;

    // Trigger validation after syncing
    _validateForm();
  }

  /// Validate form
  void _validateForm() {
    final data = formData.value;

    bool isValid =
        data.firstName.isNotEmpty &&
        data.lastName.isNotEmpty &&
        data.dob.isNotEmpty &&
        data.gender.isNotEmpty &&
        data.contact.isNotEmpty &&
        data.email.isNotEmpty &&
        data.password.isNotEmpty &&
        data.highestDegree.isNotEmpty &&
        data.majorSubject.isNotEmpty &&
        data.basicSalary > 0;

    isFormValid.value = isValid;
  }

  /// Submit teacher registration
  Future<void> submitTeacherRegistration() async {
    // Sync controllers with form data before validation
    _syncControllersToFormData();

    if (!isFormValid.value) {
      showErrorMessage(message: 'Please fill all required fields');
      return;
    }

    try {
      setLoadingState(true);

      final teacher = formData.value.toTeacherModel();
      final result = await _staffService.saveTeacher(teacher);

      if (result['success']) {
        showSuccessMessage(message: result['message']);

        // Get teacher ID from response
        final teacherId = result['teacherId'];

        if (teacherId != null) {
          // Navigate to document upload
          Get.toNamed(
            AppRoutes.teacherDocumentUpload,
            arguments: {'teacherId': teacherId},
          );
        } else {
          // If no teacher ID, go back to all teachers
          formData.value.clear();
          formData.refresh();
          _validateForm();
          Get.back(result: true);
        }
      } else {
        showErrorMessage(message: result['message']);
      }
    } catch (e) {
      print('Error submitting teacher registration: $e');
      showErrorMessage(message: 'Failed to register teacher');
    } finally {
      setLoadingState(false);
    }
  }

  /// Update existing teacher
  Future<void> updateTeacher() async {
    // Sync controllers with form data before validation
    _syncControllersToFormData();

    if (!isFormValid.value) {
      showErrorMessage(message: 'Please fill all required fields');
      return;
    }

    try {
      setLoadingState(true);

      final teacher = formData.value.toTeacherModel();
      final success = await _staffService.updateTeacher(teacher);

      if (success) {
        Get.back(result: true);
        showSuccessMessage(message: 'Teacher updated successfully');
      } else {
        showErrorMessage(message: 'Failed to update teacher');
      }
    } catch (e) {
      print('Error updating teacher: $e');
      showErrorMessage(message: 'Failed to update teacher');
    } finally {
      setLoadingState(false);
    }
  }

  /// Set form data for editing
  void setFormDataForEdit(TeacherModel teacher) {
    isEditMode.value = true;

    formData.value.teacherId = teacher.teacherId ?? 0;
    formData.value.teacherCode = teacher.teacherCode ?? '';
    formData.value.title = teacher.title ?? '';
    formData.value.firstName = teacher.firstName ?? '';
    formData.value.middleName = teacher.middleName ?? '';
    formData.value.lastName = teacher.lastName ?? '';
    formData.value.dob = teacher.dob ?? '';
    formData.value.gender = _normalizeGender(teacher.gender ?? '');
    formData.value.bloodGroup = teacher.bloodGroup ?? '';
    formData.value.maritalStatus = teacher.maritalStatus ?? '';
    formData.value.nationality = teacher.nationality ?? '';
    formData.value.fatherName = teacher.fatherName ?? '';
    formData.value.motherName = teacher.motherName ?? '';
    formData.value.contact = teacher.contact ?? '';
    final normalizedDegree = _normalizeDegree(teacher.highestDegree ?? '');
    print('DEBUG: Original degree: ${teacher.highestDegree}');
    print('DEBUG: Normalized degree: $normalizedDegree');
    print('DEBUG: Degree options: $degreeOptions');
    print(
      'DEBUG: Degree in options: ${degreeOptions.contains(normalizedDegree)}',
    );
    formData.value.highestDegree = normalizedDegree;
    formData.value.specialization = teacher.specialization ?? '';
    formData.value.teachingExperience = teacher.teachingExperience ?? '';
    formData.value.skills = teacher.skills ?? '';
    formData.value.majorSubject = teacher.majorSubject ?? '';
    formData.value.minorSubject = teacher.minorSubject ?? '';
    final normalizedDisabled = _normalizeYesNo(teacher.disabled ?? '');
    final normalizedMeditation = _normalizeYesNo(
      teacher.anyMeditationRegularly ?? '',
    );

    print('DEBUG: Original disabled: ${teacher.disabled}');
    print('DEBUG: Normalized disabled: $normalizedDisabled');
    print('DEBUG: Original meditation: ${teacher.anyMeditationRegularly}');
    print('DEBUG: Normalized meditation: $normalizedMeditation');
    print('DEBUG: YesNo options: $yesNoOptions');

    formData.value.disabled = normalizedDisabled;
    formData.value.allergic = teacher.allergic ?? '';
    formData.value.anyMeditationRegularly = normalizedMeditation;
    formData.value.basicSalary = teacher.basicSalary ?? 0;
    formData.value.allowance = teacher.allowance ?? 0;
    formData.value.classId = teacher.classId ?? 0;
    formData.value.sectionId = teacher.sectionId ?? 0;
    formData.value.className = teacher.className ?? '';
    formData.value.sectionName = teacher.sectionName ?? '';
    formData.value.bankName = teacher.bankName ?? '';
    formData.value.accountNumber = teacher.accountNumber ?? 0;
    formData.value.monthlyPaidLeaveQuota = teacher.monthlyPaidLeaveQuota ?? 0;
    formData.value.active = teacher.active ?? true;
    formData.value.status = teacher.status ?? '';
    formData.value.email = teacher.email ?? '';
    formData.value.password = teacher.password ?? '';
    formData.value.roles = teacher.roles ?? ['Teacher'];
    formData.value.ifscCode = teacher.ifscCode ?? '';

    // Explicitly update controllers for edit mode
    _updateControllersFromFormData(formData.value);
    _validateForm();
  }

  /// Clear form
  void clearForm() {
    isEditMode.value = false;
    formData.value.clear();
    // Clear all controllers
    _updateControllersFromFormData(formData.value);
    _validateForm();
  }

  /// Validate dropdown options for duplicates
  void _validateDropdownOptions() {
    // Check degree options for duplicates
    final degreeSet = degreeOptions.toSet();
    if (degreeSet.length != degreeOptions.length) {
      print('WARNING: Duplicate degree options found!');
      print('Degree options: $degreeOptions');
      print('Unique options: ${degreeSet.toList()}');
    }

    // Check gender options for duplicates
    final genderSet = genderOptions.toSet();
    if (genderSet.length != genderOptions.length) {
      print('WARNING: Duplicate gender options found!');
      print('Gender options: $genderOptions');
    }

    // Check yesNo options for duplicates
    final yesNoSet = yesNoOptions.toSet();
    if (yesNoSet.length != yesNoOptions.length) {
      print('WARNING: Duplicate yesNo options found!');
      print('YesNo options: $yesNoOptions');
    }
  }

  /// Normalize gender value to match dropdown options
  String _normalizeGender(String gender) {
    switch (gender.toLowerCase()) {
      case 'male':
        return 'Male';
      case 'female':
        return 'Female';
      default:
        return gender.isNotEmpty ? gender : '';
    }
  }

  /// Normalize degree value to match dropdown options
  String _normalizeDegree(String degree) {
    if (degree.isEmpty) return '';

    // First check if it's already in the correct format
    if (degreeOptions.contains(degree)) {
      return degree;
    }

    // Normalize based on common variations
    switch (degree.toLowerCase()) {
      case 'mbbs':
        return 'Mbbs';
      case 'btech':
      case 'b.tech':
        return 'B.Tech';
      case 'mtech':
      case 'm.tech':
        return 'M.Tech';
      case 'bsc':
      case 'b.sc':
        return 'B.Sc';
      case 'msc':
      case 'm.sc':
        return 'M.Sc';
      case 'ba':
      case 'b.a':
        return 'B.A';
      case 'ma':
      case 'm.a':
        return 'M.A';
      case 'bed':
      case 'b.ed':
        return 'B.Ed';
      case 'med':
      case 'm.ed':
        return 'M.Ed';
      case 'phd':
      case 'ph.d':
        return 'Ph.D';
      case 'bcom':
      case 'b.com':
        return 'bcom';
      case 'm.sc. in physics':
        return 'M.Sc. in Physics';
      default:
        // If no match found, return the original value
        return degree;
    }
  }

  /// Normalize Yes/No values to match dropdown options
  String _normalizeYesNo(String value) {
    if (value.isEmpty) return '';

    // First check if it's already in the correct format
    if (yesNoOptions.contains(value)) {
      return value;
    }

    // Normalize based on common variations
    switch (value.toLowerCase()) {
      case 'yes':
        return 'Yes';
      case 'no':
      case 'none':
        return 'No';
      default:
        // If no match found, return the original value
        return value;
    }
  }
}
