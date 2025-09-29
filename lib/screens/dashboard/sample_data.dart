import '../../data_modal/dashboard_models.dart';

class SampleData {
  static List<NoticeModel> getSampleNotices() {
    return [
      NoticeModel(
        noticeId: 1,
        title: 'Holiday Tomorrow',
        content: 'Tomorrow is holiday on account of rain',
        status: 'approved',
      ),
      NoticeModel(
        noticeId: 4,
        title: 'independence day....',
        content: 'Holiday on 15th Aug.',
        status: null,
      ),
      NoticeModel(
        noticeId: 2,
        title: 'Rakshabandhan',
        content: 'holiday on rakshbandhan',
        status: 'approved',
      ),
      NoticeModel(
        noticeId: 5,
        title: 'Testing',
        content: 'testing the flow',
        status: 'rejected',
      ),
      NoticeModel(
        noticeId: 6,
        title: 'haha',
        content: 'ghag',
        status: 'string',
      ),
    ];
  }

  static List<EventModel> getSampleEvents() {
    return [
      EventModel(
        eventId: 3,
        title: 'holiday',
        type: 'competition',
        date: '2025-08-07',
        time: '12:00',
        description: 'string',
        status: 'approved',
      ),
      EventModel(
        eventId: 4,
        title: 'dance competition',
        type: 'cultural',
        date: '2025-08-07',
        time: '10 Am',
        description: 'tomorrow is dance competition',
        status: 'pending',
      ),
      EventModel(
        eventId: 5,
        title: 'parents Teacher Meeting',
        type: 'meeting',
        date: '2025-08-08',
        time: '16:29',
        description:
            'thhis is to bring in your notice that tomorrow is parent teacher meeting ',
        status: 'pending',
      ),
      EventModel(
        eventId: 1,
        title: 'holiday',
        type: 'competition',
        date: '2025-08-07',
        time: '11:00',
        description: 'on rakshabandhan there is holiday tomorrow',
        status: 'approved',
      ),
      EventModel(
        eventId: 2,
        title: 'holiday',
        type: 'competition',
        date: '2025-08-07',
        time: '11:00',
        description: 'kal nhi aana hai',
        status: 'approved',
      ),
      EventModel(
        eventId: 6,
        title: 'slogan Writing',
        type: 'competition',
        date: '2025-08-14',
        time: '16:00',
        description: 'slogan writing competition is organised tomorrow for all',
        status: 'pending',
      ),
      EventModel(
        eventId: 7,
        title: 'parents Teacher Meeting',
        type: 'string',
        date: '2025-08-22',
        time: '11:00',
        description: 'string',
        status: 'pending',
      ),
    ];
  }

  static List<ComplaintModel> getSampleComplaints() {
    return [
      ComplaintModel(
        id: 1,
        title: 'Library Books Issue',
        description:
            'Some books in the library are damaged and need replacement. Students are facing difficulty in studying.',
        category: 'Infrastructure',
        status: 'pending',
        priority: 'medium',
        date: '2025-08-01',
        time: '02:30 PM',
        studentId: '12',
        studentName: 'John Doe',
        assignedTo: 'Librarian',
      ),
      ComplaintModel(
        id: 2,
        title: 'Cafeteria Food Quality',
        description:
            'The food quality in the cafeteria has deteriorated. Request for improvement in hygiene and taste.',
        category: 'Food & Beverage',
        status: 'in_progress',
        priority: 'high',
        date: '2025-07-28',
        time: '01:15 PM',
        studentId: '12',
        studentName: 'John Doe',
        assignedTo: 'Cafeteria Manager',
      ),
      ComplaintModel(
        id: 3,
        title: 'WiFi Connectivity',
        description:
            'WiFi connection in the computer lab is very slow and frequently disconnects.',
        category: 'Technology',
        status: 'resolved',
        priority: 'low',
        date: '2025-07-25',
        time: '10:45 AM',
        studentId: '12',
        studentName: 'John Doe',
        assignedTo: 'IT Support',
        response: 'WiFi routers have been upgraded and the issue is resolved.',
      ),
    ];
  }

  static DashboardStatsModel getSampleStats() {
    return DashboardStatsModel(
      totalStudents: 150,
      totalTeachers: 25,
      totalClasses: 12,
      totalEvents: 8,
      attendancePercentage: 85,
      pendingComplaints: 3,
      totalFees: 125000,
      paidFees: 87500,
      pendingFees: 37500,
    );
  }
}
