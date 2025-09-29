import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import 'package:venture_edu_pro/data_modal/vendor_models.dart';
import 'package:venture_edu_pro/screens/hr_screens/vendors/services/vendor_service.dart';
import 'package:venture_edu_pro/core/routes/app_routes.dart';

class AddVendorController extends BaseController {
  final VendorService _vendorService = Get.find<VendorService>();

  // Form data
  final Rx<VendorFormData> formData = VendorFormData().obs;
  final RxBool isFormValid = false.obs;
  final RxBool isEditMode = false.obs;

  // Text controllers
  late TextEditingController nameController;
  late TextEditingController categoryController;
  late TextEditingController contactPersonController;
  late TextEditingController phoneController;
  late TextEditingController addressController;
  late TextEditingController ageController;
  late TextEditingController aadharNumberController;
  late TextEditingController panNumberController;
  late TextEditingController bankNameController;
  late TextEditingController ifscCodeController;
  late TextEditingController accountNumberController;
  late TextEditingController companyNameController;
  late TextEditingController udyamNumberController;
  late TextEditingController contractStartdateController;
  late TextEditingController contractEndDateController;
  late TextEditingController emailController;
  late TextEditingController passwordController;

  // Bus field controllers - Map of bus index to field controllers
  final Map<int, Map<String, TextEditingController>> busControllers = {};

  @override
  void onInit() {
    super.onInit();
    _initializeControllers();
    _setupControllerListeners();
    _checkEditMode();
  }

  @override
  void onClose() {
    _disposeControllers();
    super.onClose();
  }

  /// Initialize text controllers
  void _initializeControllers() {
    nameController = TextEditingController();
    categoryController = TextEditingController();
    contactPersonController = TextEditingController();
    phoneController = TextEditingController();
    addressController = TextEditingController();
    ageController = TextEditingController();
    aadharNumberController = TextEditingController();
    panNumberController = TextEditingController();
    bankNameController = TextEditingController();
    ifscCodeController = TextEditingController();
    accountNumberController = TextEditingController();
    companyNameController = TextEditingController();
    udyamNumberController = TextEditingController();
    contractStartdateController = TextEditingController();
    contractEndDateController = TextEditingController();
    emailController = TextEditingController();
    passwordController = TextEditingController();
  }

  /// Setup controller listeners
  void _setupControllerListeners() {
    nameController.addListener(
      () => updateFormField('name', nameController.text),
    );
    categoryController.addListener(
      () => updateFormField('category', categoryController.text),
    );
    contactPersonController.addListener(
      () => updateFormField('contactPerson', contactPersonController.text),
    );
    phoneController.addListener(
      () => updateFormField('phone', phoneController.text),
    );
    addressController.addListener(
      () => updateFormField('address', addressController.text),
    );
    ageController.addListener(() => updateFormField('age', ageController.text));
    aadharNumberController.addListener(
      () => updateFormField('aadharNumber', aadharNumberController.text),
    );
    panNumberController.addListener(
      () => updateFormField('panNumber', panNumberController.text),
    );
    bankNameController.addListener(
      () => updateFormField('bankName', bankNameController.text),
    );
    ifscCodeController.addListener(
      () => updateFormField('ifscCode', ifscCodeController.text),
    );
    accountNumberController.addListener(
      () => updateFormField('accountNumber', accountNumberController.text),
    );
    companyNameController.addListener(
      () => updateFormField('companyName', companyNameController.text),
    );
    udyamNumberController.addListener(
      () => updateFormField('udyamNumber', udyamNumberController.text),
    );
    contractStartdateController.addListener(
      () => updateFormField(
        'contractStartdate',
        contractStartdateController.text,
      ),
    );
    contractEndDateController.addListener(
      () => updateFormField('contractEndDate', contractEndDateController.text),
    );
    emailController.addListener(
      () => updateFormField('email', emailController.text),
    );
    passwordController.addListener(
      () => updateFormField('password', passwordController.text),
    );
  }

  /// Dispose controllers
  void _disposeControllers() {
    nameController.dispose();
    categoryController.dispose();
    contactPersonController.dispose();
    phoneController.dispose();
    addressController.dispose();
    ageController.dispose();
    aadharNumberController.dispose();
    panNumberController.dispose();
    bankNameController.dispose();
    ifscCodeController.dispose();
    accountNumberController.dispose();
    companyNameController.dispose();
    udyamNumberController.dispose();
    contractStartdateController.dispose();
    contractEndDateController.dispose();
    emailController.dispose();
    passwordController.dispose();

    // Dispose bus controllers
    for (var busControllerMap in busControllers.values) {
      for (var controller in busControllerMap.values) {
        controller.dispose();
      }
    }
    busControllers.clear();
  }

  /// Check if in edit mode
  void _checkEditMode() {
    final args = Get.arguments as Map<String, dynamic>?;
    if (args != null && args['isEdit'] == true && args['vendor'] != null) {
      isEditMode.value = true;
      _setFormDataForEdit(args['vendor'] as VendorModel);
    }
  }

  /// Set form data for edit
  void _setFormDataForEdit(VendorModel vendor) {
    formData.value.setDataFromVendor(vendor);
    _updateControllersFromFormData();
  }

  /// Update controllers from form data
  void _updateControllersFromFormData() {
    nameController.text = formData.value.name;
    categoryController.text = formData.value.category;
    contactPersonController.text = formData.value.contactPerson;
    phoneController.text = formData.value.phone;
    addressController.text = formData.value.address;
    ageController.text = formData.value.age;
    aadharNumberController.text = formData.value.aadharNumber;
    panNumberController.text = formData.value.panNumber;
    bankNameController.text = formData.value.bankName;
    ifscCodeController.text = formData.value.ifscCode;
    accountNumberController.text = formData.value.accountNumber;
    companyNameController.text = formData.value.companyName;
    udyamNumberController.text = formData.value.udyamNumber;
    contractStartdateController.text = formData.value.contractStartdate;
    contractEndDateController.text = formData.value.contractEndDate;
    emailController.text = formData.value.email;
    passwordController.text = formData.value.password;
  }

  /// Update form field
  void updateFormField(String field, dynamic value) {
    switch (field) {
      case 'name':
        formData.value.name = value;
        break;
      case 'category':
        formData.value.category = value;
        break;
      case 'contactPerson':
        formData.value.contactPerson = value;
        break;
      case 'phone':
        formData.value.phone = value;
        break;
      case 'address':
        formData.value.address = value;
        break;
      case 'age':
        formData.value.age = value;
        break;
      case 'aadharNumber':
        formData.value.aadharNumber = value;
        break;
      case 'panNumber':
        formData.value.panNumber = value;
        break;
      case 'bankName':
        formData.value.bankName = value;
        break;
      case 'ifscCode':
        formData.value.ifscCode = value;
        break;
      case 'accountNumber':
        formData.value.accountNumber = value;
        break;
      case 'companyName':
        formData.value.companyName = value;
        break;
      case 'udyamNumber':
        formData.value.udyamNumber = value;
        break;
      case 'contractStartdate':
        formData.value.contractStartdate = value;
        break;
      case 'contractEndDate':
        formData.value.contractEndDate = value;
        break;
      case 'email':
        formData.value.email = value;
        break;
      case 'password':
        formData.value.password = value;
        break;
    }
    formData.refresh(); // Trigger reactive update
    _validateForm();
  }

  /// Update bus management toggle
  void updateBusManagement(bool enable) {
    formData.value.enableBusManagement = enable;
    if (!enable) {
      // Dispose all bus controllers when disabling
      for (var busControllerMap in busControllers.values) {
        for (var controller in busControllerMap.values) {
          controller.dispose();
        }
      }
      busControllers.clear();
      formData.value.buses.clear();
    } else if (formData.value.buses.isEmpty) {
      final newBus = BusFormData();
      formData.value.buses.add(newBus);
      _createBusControllers(0, newBus);
    } else {
      // Create controllers for existing buses if they don't exist
      for (int i = 0; i < formData.value.buses.length; i++) {
        if (!busControllers.containsKey(i)) {
          _createBusControllers(i, formData.value.buses[i]);
        }
      }
    }
    formData.refresh(); // Trigger reactive update
    _validateForm();
  }

  /// Add new bus
  void addBus() {
    final newBus = BusFormData();
    formData.value.buses.add(newBus);
    final busIndex = formData.value.buses.length - 1;
    _createBusControllers(busIndex, newBus);
    formData.refresh(); // Trigger reactive update
    _validateForm();
  }

  /// Remove bus
  void removeBus(int index) {
    if (formData.value.buses.length > index) {
      // Dispose controllers for this bus
      _disposeBusControllers(index);
      formData.value.buses.removeAt(index);
      formData.refresh(); // Trigger reactive update
      _validateForm();
    }
  }

  /// Create controllers for a bus
  void _createBusControllers(int busIndex, BusFormData bus) {
    print('Creating controllers for bus $busIndex');
    if (!busControllers.containsKey(busIndex)) {
      busControllers[busIndex] = {
        'busNo': TextEditingController(text: bus.busNo),
        'noOfSeats': TextEditingController(text: bus.noOfSeats.toString()),
        'registrationNo': TextEditingController(text: bus.registrationNo),
        'licenseNo': TextEditingController(text: bus.licenseNo),
        'contactNumber': TextEditingController(text: bus.contactNumber),
        'driverName': TextEditingController(text: bus.driverName),
      };
      print(
        'Controllers created for bus $busIndex: ${busControllers[busIndex]!.keys.toList()}',
      );
    } else {
      print('Controllers already exist for bus $busIndex');
    }
  }

  /// Dispose controllers for a bus
  void _disposeBusControllers(int busIndex) {
    if (busControllers.containsKey(busIndex)) {
      for (var controller in busControllers[busIndex]!.values) {
        controller.dispose();
      }
      busControllers.remove(busIndex);
    }
  }

  /// Get controller for a bus field
  TextEditingController? getBusController(int busIndex, String field) {
    print('getBusController called: busIndex=$busIndex, field=$field');
    print('Available bus controllers: ${busControllers.keys.toList()}');
    if (busControllers.containsKey(busIndex)) {
      print(
        'Bus $busIndex controllers: ${busControllers[busIndex]!.keys.toList()}',
      );
    }
    return busControllers[busIndex]?[field];
  }

  /// Update bus field
  void updateBusField(int busIndex, String field, dynamic value) {
    print(
      'updateBusField called: busIndex=$busIndex, field=$field, value=$value',
    );
    if (busIndex < formData.value.buses.length) {
      switch (field) {
        case 'busNo':
          formData.value.buses[busIndex].busNo = value;
          print('Updated busNo to: ${formData.value.buses[busIndex].busNo}');
          break;
        case 'busType':
          formData.value.buses[busIndex].busType = value;
          print(
            'Updated busType to: ${formData.value.buses[busIndex].busType}',
          );
          break;
        case 'noOfSeats':
          formData.value.buses[busIndex].noOfSeats =
              int.tryParse(value.toString()) ?? 0;
          print(
            'Updated noOfSeats to: ${formData.value.buses[busIndex].noOfSeats}',
          );
          break;
        case 'registrationNo':
          formData.value.buses[busIndex].registrationNo = value;
          break;
        case 'licenseNo':
          formData.value.buses[busIndex].licenseNo = value;
          break;
        case 'contactNumber':
          formData.value.buses[busIndex].contactNumber = value;
          break;
        case 'driverName':
          formData.value.buses[busIndex].driverName = value;
          print(
            'Updated driverName to: ${formData.value.buses[busIndex].driverName}',
          );
          break;
      }
      // Update the corresponding controller
      if (busControllers.containsKey(busIndex)) {
        final controller = busControllers[busIndex]![field];
        if (controller != null && controller.text != value.toString()) {
          controller.text = value.toString();
        }
      }
      formData.refresh(); // Trigger reactive update
      _validateForm();
    } else {
      print(
        'ERROR: busIndex $busIndex is out of range. Buses length: ${formData.value.buses.length}',
      );
    }
  }

  /// Validate form
  void _validateForm() {
    final data = formData.value;

    // Check basic required fields
    bool nameValid = data.name.isNotEmpty;
    bool categoryValid = data.category.isNotEmpty;
    bool contactPersonValid = data.contactPerson.isNotEmpty;
    bool phoneValid = data.phone.isNotEmpty;
    bool addressValid = data.address.isNotEmpty;
    bool emailValid = data.email.isNotEmpty;

    bool isValid =
        nameValid &&
        categoryValid &&
        contactPersonValid &&
        phoneValid &&
        addressValid &&
        emailValid;

    // Debug logging
    print('Form Validation:');
    print('Name: $nameValid (${data.name})');
    print('Category: $categoryValid (${data.category})');
    print('Contact Person: $contactPersonValid (${data.contactPerson})');
    print('Phone: $phoneValid (${data.phone})');
    print('Address: $addressValid (${data.address})');
    print('Email: $emailValid (${data.email})');
    print('Bus Management Enabled: ${data.enableBusManagement}');

    // Validate buses if bus management is enabled
    if (data.enableBusManagement) {
      print('Validating ${data.buses.length} buses...');
      for (int i = 0; i < data.buses.length; i++) {
        var bus = data.buses[i];
        bool busNoValid = bus.busNo.isNotEmpty;
        bool busTypeValid = bus.busType.isNotEmpty;
        bool driverNameValid = bus.driverName.isNotEmpty;
        bool noOfSeatsValid = bus.noOfSeats > 0;

        print('Bus $i:');
        print('  Bus No: $busNoValid (${bus.busNo})');
        print('  Bus Type: $busTypeValid (${bus.busType})');
        print('  Driver Name: $driverNameValid (${bus.driverName})');
        print('  No of Seats: $noOfSeatsValid (${bus.noOfSeats})');

        if (!busNoValid ||
            !busTypeValid ||
            !driverNameValid ||
            !noOfSeatsValid) {
          isValid = false;
          break;
        }
      }
    }

    print('Overall Form Valid: $isValid');
    print('---');

    isFormValid.value = isValid;
    isFormValid.refresh(); // Trigger reactive update
  }

  /// Submit vendor
  Future<void> submitVendor() async {
    if (!isFormValid.value) return;

    try {
      setLoadingState(true);
      final vendor = formData.value.toVendorModel();

      if (isEditMode.value) {
        await _vendorService.updateVendor(vendor);
        Get.back(result: true);
        showSuccessMessage(message: 'Vendor updated successfully');
      } else {
        final result = await _vendorService.saveVendor(vendor);
        Get.back(result: true);
        showSuccessMessage(message: 'Vendor added successfully');

        // Navigate to document upload after successful vendor creation
        if (result != null && result['success'] == true) {
          final vendorId = result['data']?['vendorId'];
          if (vendorId != null) {
            Get.toNamed(
              AppRoutes.vendorDocumentUpload,
              arguments: {'vendorId': vendorId},
            );
          }
        }
      }
    } catch (e) {
      showErrorMessage(message: 'Failed to save vendor: ${e.toString()}');
    } finally {
      setLoadingState(false);
    }
  }

  /// Clear form
  void clearForm() {
    formData.value = VendorFormData();
    _updateControllersFromFormData();
    _validateForm();
  }

  /// Get page title
  String get pageTitle => isEditMode.value ? 'Edit Vendor' : 'Add Vendor';

  /// Get submit button text
  String get submitButtonText =>
      isEditMode.value ? 'Update Vendor' : 'Add Vendor';
}
