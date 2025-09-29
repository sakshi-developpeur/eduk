# Dashboard Implementation

This directory contains the role-based dashboard implementation for the School Management System.

## Features

- **Role-based Dashboard**: Different dashboard layouts for different user roles (STUDENT, TEACHER, ADMIN, ACCOUNT, HR, CLASSTEACHER)
- **Real-time Data**: Fetches data from APIs for notices, events, and complaints
- **Modern UI**: Beautiful, responsive design with gradient headers and card-based layout
- **Interactive Elements**: Quick actions, refresh functionality, and navigation
- **Sample Data**: Includes sample data for testing and development

## File Structure

```
lib/screens/dashboard/
├── dashboard_controller.dart      # Main controller with business logic
├── dashboard_service.dart         # API service for data fetching
├── dashboard_view.dart           # Main dashboard UI
├── sample_data.dart              # Sample data for testing
├── widgets/                      # Reusable dashboard widgets
│   ├── dashboard_header.dart     # Header with role-specific title and time
│   ├── notice_card.dart          # Notice display card
│   ├── event_card.dart           # Event display card
│   ├── complaint_card.dart       # Complaint display card
│   ├── stats_card.dart           # Statistics display cards
│   └── role_specific_content.dart # Role-specific dashboard content
└── README.md                     # This documentation
```

## API Endpoints

The dashboard integrates with the following API endpoints:

- `notice/getAllNotice` - Fetch all notices
- `upcomingEvent/getAllEvents` - Fetch all events
- `complain/getComplainByStudentId?studentId=12` - Fetch complaints by student ID

## Role-based Features

### Student Dashboard
- Attendance percentage
- Fees summary with payment progress
- Latest notices and events
- Personal complaints
- Quick actions: View Timetable, Check Attendance, Pay Fees, Submit Complaint

### Teacher Dashboard
- Class and student statistics
- Attendance management
- Quick actions: Take Attendance, View Classes, Grade Students, View Reports

### Admin Dashboard
- Overall system statistics
- User management
- Quick actions: Manage Users, View Reports, System Settings, Manage Events

### Account Dashboard
- Financial overview
- Fee collection statistics
- Payment progress tracking

### HR Dashboard
- Staff management
- Attendance tracking
- Event management

### Class Teacher Dashboard
- Class-specific statistics
- Student management for assigned class

## Usage

1. The dashboard automatically detects the user's role from `UserData().getLoginData.role`
2. Displays role-specific content and statistics
3. Fetches real-time data from APIs
4. Provides quick actions based on user role
5. Supports pull-to-refresh functionality

## Customization

### Adding New Roles
1. Add the role to the switch statement in `dashboard_controller.dart`
2. Create role-specific content in `role_specific_content.dart`
3. Add quick actions in `dashboard_view.dart`

### Modifying UI
- Update colors in `app_color.dart`
- Modify spacing and dimensions in `dimension.dart`
- Customize card designs in individual widget files

### API Integration
- Uncomment the actual API calls in `dashboard_service.dart`
- Comment out the sample data returns
- Ensure proper error handling

## Dependencies

- `get` - State management
- `flutter_screenutil` - Responsive design
- `get_storage` - Local storage for user data

## Sample Data

The dashboard includes comprehensive sample data for testing:
- 4 sample notices with different priorities
- 5 sample events including classes and breaks
- 3 sample complaints with different statuses
- Complete dashboard statistics

To use real API data, simply uncomment the API calls in `dashboard_service.dart` and comment out the sample data returns.
