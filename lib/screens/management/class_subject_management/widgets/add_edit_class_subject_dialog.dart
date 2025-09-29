import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import 'package:venture_edu_pro/app_manager/utils/app_color.dart';
import 'package:venture_edu_pro/data_modal/student_registration_models.dart';
import 'package:venture_edu_pro/data_modal/subject_model.dart';
import 'package:venture_edu_pro/data_modal/stream_model.dart' as stream_model;

class AddEditClassSubjectDialog extends StatefulWidget {
  final Function(int, int, List<int>, String, String, List<String>) onSave;
  final List<ClassModel> classes;
  final List<stream_model.StreamModel> streams;
  final List<SubjectModel> subjects;
  final bool isEdit;
  final int? initialClassId;
  final int? initialStreamId;
  final List<int>? initialSubjectIds;
  final String? initialClassName;
  final String? initialStreamName;
  final List<String>? initialSubjectNames;

  const AddEditClassSubjectDialog({
    super.key,
    required this.onSave,
    required this.classes,
    required this.streams,
    required this.subjects,
    this.isEdit = false,
    this.initialClassId,
    this.initialStreamId,
    this.initialSubjectIds,
    this.initialClassName,
    this.initialStreamName,
    this.initialSubjectNames,
  });

  @override
  State<AddEditClassSubjectDialog> createState() => _AddEditClassSubjectDialogState();
}

class _AddEditClassSubjectDialogState extends State<AddEditClassSubjectDialog> {
  final _formKey = GlobalKey<FormState>();
  final _searchController = TextEditingController();

  ClassModel? selectedClass;
  stream_model.StreamModel? selectedStream;
  List<int> selectedSubjectIds = [];
  List<String> selectedSubjectNames = [];
  String searchQuery = '';

  @override
  void initState() {
    super.initState();
    if (widget.isEdit) {
      // Find the selected class
      selectedClass = widget.classes.firstWhereOrNull((c) => c.classId == widget.initialClassId);
      // Find the selected stream
      selectedStream = widget.streams.firstWhereOrNull((s) => s.streamId == widget.initialStreamId);
      selectedSubjectIds = List.from(widget.initialSubjectIds ?? []);
      selectedSubjectNames = List.from(widget.initialSubjectNames ?? []);
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Container(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.9,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildHeader(),
            Flexible(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(20.w),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildClassDropdown(),
                          SizedBox(height: 16.h),
                          _buildStreamDropdown(),
                          SizedBox(height: 16.h),
                          _buildSubjectsSection(),
                      if (selectedSubjectNames.isNotEmpty) ...[
                        SizedBox(height: 16.h),
                        _buildSelectedSubjectsSection(),
                      ],
                    ],
                  ),
                ),
              ),
            ),
            _buildActionButtons(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: AppColor.primaryColor,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16.r),
          topRight: Radius.circular(16.r),
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.subject_rounded,
            color: Colors.white,
            size: 24.w,
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              widget.isEdit ? 'Edit Class Subjects' : 'Add Class Subjects',
              style: MyTextTheme.largeBCB.copyWith(
                fontSize: 18.sp,
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          IconButton(
            onPressed: () => Get.back(),
            icon: const Icon(Icons.close_rounded, color: Colors.white),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
        ],
      ),
    );
  }

  Widget _buildClassDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Class *',
          style: MyTextTheme.mediumBCB.copyWith(
            fontSize: 14.sp,
            color: const Color(0xFF374151),
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 8.h),
        DropdownButtonFormField<ClassModel>(
          value: selectedClass,
          decoration: InputDecoration(
            hintText: 'Select Class',
            hintStyle: MyTextTheme.mediumBCN.copyWith(
              fontSize: 14.sp,
              color: const Color(0xFF94A3B8),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: const BorderSide(color: AppColor.primaryColor),
            ),
            contentPadding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 12.h,
            ),
          ),
          items: widget.classes.map((classModel) {
            return DropdownMenuItem<ClassModel>(
              value: classModel,
              child: Text(
                classModel.className,
                style: MyTextTheme.mediumBCB.copyWith(
                  fontSize: 14.sp,
                  color: const Color(0xFF1E293B),
                ),
              ),
            );
          }).toList(),
          onChanged: (classModel) {
            setState(() {
              selectedClass = classModel;
            });
          },
          validator: (value) {
            if (value == null) {
              return 'Please select a class';
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildStreamDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Stream *',
          style: MyTextTheme.mediumBCB.copyWith(
            fontSize: 14.sp,
            color: const Color(0xFF374151),
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 8.h),
        DropdownButtonFormField<stream_model.StreamModel>(
          value: selectedStream,
          decoration: InputDecoration(
            hintText: 'Select Stream',
            hintStyle: MyTextTheme.mediumBCN.copyWith(
              fontSize: 14.sp,
              color: const Color(0xFF94A3B8),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: const BorderSide(color: AppColor.primaryColor),
            ),
            contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
            isDense: true,
          ),
          items: widget.streams.map((stream) {
            return DropdownMenuItem<stream_model.StreamModel>(
              value: stream,
              child: Text(
                stream.streamName,
                style: MyTextTheme.mediumBCB.copyWith(
                  fontSize: 14.sp,
                  color: const Color(0xFF1E293B),
                ),
              ),
            );
          }).toList(),
          onChanged: (stream_model.StreamModel? newValue) {
            setState(() {
              selectedStream = newValue;
            });
          },
          validator: (value) {
            if (value == null) {
              return 'Please select a stream';
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildSubjectsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Subjects *',
          style: MyTextTheme.mediumBCB.copyWith(
            fontSize: 14.sp,
            color: const Color(0xFF374151),
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 8.h),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: const Color(0xFFE2E8F0)),
            borderRadius: BorderRadius.circular(12.r),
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
              // Header with search
              Container(
                padding: EdgeInsets.all(12.w),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(12.r),
                    topRight: Radius.circular(12.r),
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.search_rounded,
                          color: const Color(0xFF94A3B8),
                          size: 20.w,
                        ),
                        SizedBox(width: 8.w),
                        Expanded(
                          child: Text(
                            'Select subjects (${selectedSubjectIds.length} selected)',
                            style: MyTextTheme.mediumBCB.copyWith(
                              fontSize: 14.sp,
                              color: const Color(0xFF64748B),
                            ),
                          ),
                        ),
                        if (selectedSubjectIds.isNotEmpty)
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedSubjectIds.clear();
                                selectedSubjectNames.clear();
                              });
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                              decoration: BoxDecoration(
                                color: AppColor.primaryColor.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(6.r),
                              ),
                              child: Text(
                                'Clear All',
                                style: MyTextTheme.smallBCB.copyWith(
                                  fontSize: 12.sp,
                                  color: AppColor.primaryColor,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                    SizedBox(height: 8.h),
                    TextField(
                      controller: _searchController,
                      onChanged: (value) {
                        setState(() {
                          searchQuery = value.toLowerCase();
                        });
                      },
                      decoration: InputDecoration(
                        hintText: 'Search subjects...',
                        hintStyle: MyTextTheme.mediumBCN.copyWith(
                          fontSize: 12.sp,
                          color: const Color(0xFF94A3B8),
                        ),
                        prefixIcon: Icon(
                          Icons.search_rounded,
                          color: const Color(0xFF94A3B8),
                          size: 18.w,
                        ),
                        suffixIcon: searchQuery.isNotEmpty
                            ? GestureDetector(
                                onTap: () {
                                  _searchController.clear();
                                  setState(() {
                                    searchQuery = '';
                                  });
                                },
                                child: Icon(
                                  Icons.clear_rounded,
                                  color: const Color(0xFF94A3B8),
                                  size: 18.w,
                                ),
                              )
                            : null,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.r),
                          borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.r),
                          borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.r),
                          borderSide: const BorderSide(color: AppColor.primaryColor),
                        ),
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 8.h,
                        ),
                        isDense: true,
                      ),
                      style: MyTextTheme.mediumBCB.copyWith(
                        fontSize: 12.sp,
                        color: const Color(0xFF1E293B),
                      ),
                    ),
                  ],
                ),
              ),
                  // Subjects list
                  Container(
                    height: 250.h,
                    child: _getFilteredSubjects().isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.search_off_rounded,
                              color: const Color(0xFF94A3B8),
                              size: 32.w,
                            ),
                            SizedBox(height: 8.h),
                            Text(
                              searchQuery.isNotEmpty 
                                  ? 'No subjects found for "$searchQuery"'
                                  : 'No subjects available',
                              style: MyTextTheme.mediumBCN.copyWith(
                                fontSize: 14.sp,
                                color: const Color(0xFF94A3B8),
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: EdgeInsets.zero,
                        itemCount: _getFilteredSubjects().length,
                        itemBuilder: (context, index) {
                          final subject = _getFilteredSubjects()[index];
                          final isSelected = selectedSubjectIds.contains(subject.subjectId);
                    
                    return Container(
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: const Color(0xFFF1F5F9),
                            width: 1,
                          ),
                        ),
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: () {
                            setState(() {
                              if (isSelected) {
                                selectedSubjectIds.remove(subject.subjectId);
                                selectedSubjectNames.remove(subject.subjectName);
                              } else {
                                selectedSubjectIds.add(subject.subjectId);
                                selectedSubjectNames.add(subject.subjectName);
                              }
                            });
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                            child: Row(
                              children: [
                                Container(
                                  width: 20.w,
                                  height: 20.w,
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: isSelected ? AppColor.primaryColor : const Color(0xFFD1D5DB),
                                      width: 2,
                                    ),
                                    borderRadius: BorderRadius.circular(4.r),
                                    color: isSelected ? AppColor.primaryColor : Colors.transparent,
                                  ),
                                  child: isSelected
                                      ? Icon(
                                          Icons.check_rounded,
                                          color: Colors.white,
                                          size: 14.w,
                                        )
                                      : null,
                                ),
                                SizedBox(width: 12.w),
                                Expanded(
                                  child: Text(
                                    subject.subjectName,
                                    style: MyTextTheme.mediumBCB.copyWith(
                                      fontSize: 14.sp,
                                      color: isSelected ? AppColor.primaryColor : const Color(0xFF1E293B),
                                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                                    ),
                                  ),
                                ),
                                if (isSelected)
                                  Container(
                                    padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                                    decoration: BoxDecoration(
                                      color: AppColor.primaryColor.withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(12.r),
                                    ),
                                    child: Text(
                                      'Selected',
                                      style: MyTextTheme.smallBCB.copyWith(
                                        fontSize: 10.sp,
                                        color: AppColor.primaryColor,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                        },
                      ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSelectedSubjectsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              Icons.check_circle_rounded,
              color: AppColor.primaryColor,
              size: 18.w,
            ),
            SizedBox(width: 8.w),
            Text(
              'Selected Subjects (${selectedSubjectNames.length})',
              style: MyTextTheme.mediumBCB.copyWith(
                fontSize: 14.sp,
                color: const Color(0xFF374151),
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        SizedBox(height: 12.h),
        Container(
          padding: EdgeInsets.all(12.w),
          decoration: BoxDecoration(
            color: const Color(0xFFF8FAFC),
            borderRadius: BorderRadius.circular(8.r),
            border: Border.all(color: const Color(0xFFE2E8F0)),
          ),
          child: selectedSubjectNames.isEmpty
              ? Center(
                  child: Text(
                    'No subjects selected',
                    style: MyTextTheme.mediumBCN.copyWith(
                      fontSize: 14.sp,
                      color: const Color(0xFF94A3B8),
                    ),
                  ),
                )
              : Wrap(
                  spacing: 8.w,
                  runSpacing: 8.h,
                  children: selectedSubjectNames.asMap().entries.map((entry) {
                    final index = entry.key;
                    final subjectName = entry.value;
                    return Container(
                      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF3B82F6), Color(0xFF1D4ED8)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(20.r),
                        boxShadow: [
                          BoxShadow(
                            color: AppColor.primaryColor.withOpacity(0.2),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.book_rounded,
                            color: Colors.white,
                            size: 14.w,
                          ),
                          SizedBox(width: 6.w),
                          Text(
                            subjectName,
                            style: MyTextTheme.smallBCB.copyWith(
                              fontSize: 12.sp,
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(width: 6.w),
                          GestureDetector(
                            onTap: () => _removeSubject(index),
                            child: Container(
                              padding: EdgeInsets.all(2.w),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(10.r),
                              ),
                              child: Icon(
                                Icons.close_rounded,
                                size: 12.w,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
        ),
      ],
    );
  }

  Widget _buildActionButtons() {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(16.r),
          bottomRight: Radius.circular(16.r),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton(
              onPressed: () => Get.back(),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Color(0xFFE2E8F0)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.r),
                ),
                padding: EdgeInsets.symmetric(vertical: 12.h),
              ),
              child: Text(
                'Cancel',
                style: MyTextTheme.mediumBCB.copyWith(
                  fontSize: 14.sp,
                  color: const Color(0xFF64748B),
                ),
              ),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: ElevatedButton(
              onPressed: _saveClassSubject,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColor.primaryColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.r),
                ),
                padding: EdgeInsets.symmetric(vertical: 12.h),
              ),
              child: Text(
                widget.isEdit ? 'Update' : 'Save',
                style: MyTextTheme.mediumBCB.copyWith(
                  fontSize: 14.sp,
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _removeSubject(int index) {
    setState(() {
      selectedSubjectIds.removeAt(index);
      selectedSubjectNames.removeAt(index);
    });
  }

  List<SubjectModel> _getFilteredSubjects() {
    if (searchQuery.isEmpty) {
      return widget.subjects;
    }
    return widget.subjects.where((subject) {
      return subject.subjectName.toLowerCase().contains(searchQuery);
    }).toList();
  }

  void _saveClassSubject() {
    if (_formKey.currentState!.validate()) {
      if (selectedSubjectIds.isEmpty) {
        Get.snackbar(
          'Error',
          'Please select at least one subject',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        return;
      }

      widget.onSave(
        selectedClass!.classId,
        selectedStream!.streamId,
        selectedSubjectIds,
        selectedClass!.className,
        selectedStream!.streamName,
        selectedSubjectNames,
      );
      Get.back();
    }
  }
}
