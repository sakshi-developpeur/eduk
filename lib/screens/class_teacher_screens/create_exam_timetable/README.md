# Create Exam Timetable Feature

A comprehensive exam timetable creation system for class teachers that allows them to schedule exams for their class subjects with proper validation and conflict detection.

## 📁 Directory Structure

```
lib/screens/class_teacher_screens/create_exam_timetable/
├── controllers/
│   └── exam_timetable_controller.dart
├── services/
│   └── exam_timetable_service.dart
├── views/
│   └── create_exam_timetable_view.dart
└── widgets/
    ├── exam_settings_header.dart
    ├── exam_type_dropdown.dart
    ├── subject_exam_row.dart
    ├── subject_table_header.dart
    └── validation_panel.dart
```

## 🎯 Features

### Core Features
- **Dynamic Subject Loading**: Automatically loads subjects for teacher's class using API `classSubject/class-subjects/{classId}`
- **Exam Type Selection**: Fetches available exam types from API `examMaster/getAllExam`
- **Future Date Validation**: Ensures exam dates are only in the future
- **Time Conflict Detection**: Checks for overlapping exam times on the same date
- **Suggested Durations**: Auto-suggests exam duration based on subject type
- **Real-time Validation**: Validates form data in real-time with error display
- **Professional UI**: Matches the exact design from the provided image

### API Integration
- **Get Class Subjects**: `classSubject/class-subjects/{classId}`
- **Get Exam Types**: `examMaster/getAllExam`
- **Create Exam Timetable**: `api/exams/creatExamtime`

### Data Models
- **ClassSubjectModel**: For class subjects API response
- **ExamTypeModel**: For exam types API response
- **ExamSubjectRow**: Individual subject exam details
- **CreateExamTimetableRequest**: API submission payload

## 🛠 Technical Implementation

### Service Layer (`ExamTimetableService`)
```dart
// Get class subjects by class ID
Future<List<ClassSubjectModel>> getClassSubjects(int classId)

// Get all exam types
Future<List<ExamTypeModel>> getAllExamTypes()

// Create exam timetable
Future<bool> createExamTimetable(CreateExamTimetableRequest request)

// Validation and conflict detection
Map<String, dynamic> validateExamTimetable(CreateExamTimetableRequest request)
List<String> checkTimeConflicts(List<ExamSubjectRow> subjects)
```

### Controller Layer (`ExamTimetableController`)
```dart
// State management with GetX observables
final RxList<ExamSubjectRow> examSubjects
final Rx<ExamTypeModel?> selectedExamType
final RxList<String> validationErrors
final RxList<String> timeConflicts

// Methods
Future<void> submitExamTimetable()
void updateSubjectExamDate(int index, String date)
void updateSubjectStartTime(int index, String time)
void updateSubjectEndTime(int index, String time)
```

### UI Components

#### 1. ExamSettingsHeader
- Global exam settings section
- Exam name input field
- Exam type dropdown
- Class information display

#### 2. ExamTypeDropdown
- Dynamic loading of exam types
- Loading state indicator
- Proper error handling

#### 3. SubjectExamRow
- Individual subject exam configuration
- Date picker with future date validation
- Time pickers for start/end times
- Duration input with suggestions
- Visual completion indicators

#### 4. SubjectTableHeader
- Professional table header design
- Consistent column layout

#### 5. ValidationPanel
- Real-time validation error display
- Time conflict warnings
- Clear error messaging

## 📊 API Request/Response Structure

### Class Subjects API Response
```json
[
  {
    \"classSubjectId\": 4,
    \"classId\": 5,
    \"streamId\": 0,
    \"subjectId\": [2, 1, 3, 52, 102],
    \"className\": \"4th\",
    \"streamName\": \"N/A\",
    \"subjectName\": [\"History\", \"English\", \"Geography\", \"hindi\", \"math\"]
  }
]
```

### Exam Types API Response
```json
{
  \"data\": [
    {
      \"examMasterId\": 1,
      \"examType\": \"test\"
    },
    {
      \"examMasterId\": 2,
      \"examType\": \"test 2\"
    },
    {
      \"examMasterId\": 3,
      \"examType\": \"Half-yearly\"
    }
  ],
  \"message\": \"Accept\",
  \"status\": 200
}
```

### Create Exam Timetable Request
```json
{
  \"examId\": 0,
  \"examName\": \"Mid Term Examination\",
  \"examType\": \"Half-yearly\",
  \"examMasterId\": 3,
  \"classId\": 5,
  \"sectionId\": 1,
  \"streamId\": 0,
  \"teacherId\": 1,
  \"firstName\": \"John\",
  \"className\": \"4th\",
  \"sectionName\": \"A\",
  \"streamName\": \"N/A\",
  \"data\": [
    {
      \"subjectId\": 2,
      \"subjectName\": \"History\",
      \"startTime\": \"10:00 AM\",
      \"endTime\": \"1:00 PM\",
      \"examDate\": \"2025-09-28\",
      \"duration\": \"3 hours\"
    }
  ]
}
```

## 🎨 UI Features

### Design Elements
- **Modern Material Design**: Following app's design system
- **Gradient Headers**: Beautiful gradient backgrounds matching the image
- **Table Layout**: Professional table structure for subject scheduling
- **Date/Time Pickers**: Native iOS/Android date and time selection
- **Validation Indicators**: Visual feedback for form completion
- **Loading States**: Skeleton loading and progress indicators
- **Error Handling**: Clear error messages and retry options

### Validation Features
- **Future Date Only**: Date picker only allows future dates
- **Time Range Validation**: Start time must be before end time
- **Conflict Detection**: Checks for overlapping exams on same date
- **Required Field Validation**: All fields must be completed
- **Real-time Feedback**: Instant validation as user types

### Interactive Elements
- **Smart Suggestions**: Auto-suggests duration based on subject
- **Auto-complete**: Exam name suggestion based on type and class
- **Visual Progress**: Shows completion status for each subject
- **Conflict Alerts**: Highlights time conflicts in real-time

## 🔗 Teacher Data Integration

### Automatic Data Loading
The system automatically retrieves:
- Teacher's assigned class ID
- Class and section information
- Teacher name and ID
- Subject list for the class

### Smart Defaults
- Auto-populates teacher information
- Suggests exam names based on type and class
- Provides subject-specific duration suggestions
- Pre-fills form with logical defaults

## 📱 Usage

### Navigation
```dart
// Navigate to exam timetable creation
Get.toNamed('/create-exam-timetable');
```

### Controller Usage
```dart
// Get controller instance
final controller = Get.find<ExamTimetableController>();

// Submit exam timetable
await controller.submitExamTimetable();

// Update subject timing
controller.updateSubjectExamDate(0, '2025-09-28');
controller.updateSubjectStartTime(0, '10:00 AM');
```

### Service Usage
```dart
// Initialize service
final service = ExamTimetableService();

// Get class subjects
final subjects = await service.getClassSubjects(classId);

// Create exam timetable
final success = await service.createExamTimetable(request);
```

## 🔧 Dependency Injection

### Binding Setup
```dart
class CreateExamTimetableBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ExamTimetableService>(() => ExamTimetableService());
    Get.lazyPut<ExamTimetableController>(() => ExamTimetableController());
  }
}
```

### Route Configuration
Add to your routes:
```dart
GetPage(
  name: '/create-exam-timetable',
  page: () => const CreateExamTimetableView(),
  binding: CreateExamTimetableBinding(),
),
```

## 🚀 Key Benefits

1. **Future-Date Only**: Prevents scheduling exams in the past
2. **Conflict Detection**: Automatically detects and warns about time conflicts
3. **Smart Suggestions**: Intelligent duration suggestions based on subject
4. **Professional UI**: Exact match to the provided design image
5. **Real-time Validation**: Instant feedback as user fills the form
6. **Teacher Integration**: Seamlessly uses teacher's class and profile data
7. **Error Prevention**: Comprehensive validation prevents invalid submissions
8. **Mobile Responsive**: Works perfectly on all device sizes

## 🎯 Validation Rules

1. **Date Validation**: Only future dates allowed
2. **Time Validation**: Start time must be before end time
3. **Conflict Detection**: No overlapping exams on same date
4. **Required Fields**: All fields must be completed
5. **Exam Name**: Must be provided and non-empty
6. **Exam Type**: Must be selected from available options
7. **Duration**: Must be specified for each subject

## 🔍 Error Handling

- **API Errors**: Graceful handling with user-friendly messages
- **Validation Errors**: Clear, actionable error messages
- **Time Conflicts**: Detailed conflict information
- **Network Issues**: Retry mechanisms and offline indicators
- **Form Validation**: Real-time validation with visual feedback

---

This feature provides a complete, professional exam timetable creation system that matches your design requirements and integrates seamlessly with your existing project architecture! 🎉