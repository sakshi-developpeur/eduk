# Submit Complaint Feature

This is a comprehensive complaint submission form that matches your UI requirements. Here's what has been implemented:

## Features Implemented

### 1. **Service Layer** (`add_complain_service.dart`)
- `getAllClasses()` - Fetches classes from `classmaster/getAllClass`
- `getSectionsByClassId()` - Fetches sections from `sectionmaster/getSectionByClassId?classId=X`
- `getStudentsByClassAndSection()` - Fetches students from `student/getStudentByClassAndSectionId?classId=X&sectionId=Y`
- `submitComplain()` - Submits the complaint data

### 2. **Controller Layer** (`add_complain_controller.dart`)
- Manages form state and validation
- Handles cascading dropdowns (Class → Section → Students)
- Form controllers for all input fields
- Loading states for each dropdown
- Date picker integration
- Form validation and submission

### 3. **View Layer** (`add_complain_view.dart`)
- Responsive UI matching your screenshot
- Two-column layout for form fields
- Cascading dropdowns with proper loading states
- Form validation with error messages
- Clear and Submit buttons
- Proper styling using your app's theme

### 4. **Data Models**
- Uses existing `ClassModel`, `SectionModel`, and `StudentRecordModel`
- Integrates with your existing API structure

## Form Fields Included
- **Class*** - Dropdown populated from API
- **Section*** - Dropdown populated based on selected class
- **Student Name*** - Dropdown populated based on selected class and section  
- **Subject*** - Text input field
- **Category*** - Text input field
- **Incident Date*** - Date picker field
- **Description*** - Multi-line text area
- **Action Taken** - Optional multi-line text area

## How to Use

### 1. Add to Routes
Add this to your app routes:
```dart
GetPage(
  name: '/submit-complain',
  page: () => const AddComplainView(),
  binding: SubmitComplainBinding(),
),
```

### 2. Navigate to the Screen
```dart
Get.toNamed('/submit-complain');
// or
Get.to(() => const AddComplainView(), binding: SubmitComplainBinding());
```

### 3. API Endpoint Configuration
Update the submit complaint endpoint in the service if needed:
```dart
// In add_complain_service.dart, line ~66
final response = await _apiRepository.postApi(
  'your-actual-complaint-endpoint', // Update this
  complainData,
);
```

## API Data Flow

1. **On Screen Load**: Fetches all classes
2. **Class Selection**: Fetches sections for selected class
3. **Section Selection**: Fetches students for selected class and section
4. **Form Submission**: Sends complaint data with all selected values

## Data Structure Sent on Submit
```json
{
  "classId": 5,
  "sectionId": 3, 
  "studentId": 123,
  "subject": "User entered subject",
  "category": "User entered category",
  "incidentDate": "2025-01-15",
  "description": "User entered description",
  "actionTaken": "User entered action taken (optional)",
  "submittedAt": "2025-01-15T10:30:00.000Z"
}
```

## Validation Rules
- All fields marked with * are required
- Class, Section, and Student must be selected
- Incident date must be selected
- Subject, Category, and Description must not be empty
- Action Taken is optional

## Loading States
- Shows loading indicators for each dropdown while data is being fetched
- Disables dependent dropdowns until prerequisite data is selected
- Shows loading state on submit button during submission

## Error Handling
- Network errors are caught and displayed as toast messages
- Form validation errors are shown inline
- Proper user feedback for all operations

The implementation follows your existing project patterns and reuses your established components and styling system.