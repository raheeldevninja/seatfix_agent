import 'package:cloud_firestore/cloud_firestore.dart';

class TicketSeeder {
  static final List initialTickets = [
    {
      "deskId": "B-12",
      "floor": "Floor 2",
      "category": "HVAC & Electrical",
      "priority": "High",
      "summary": "AC leaking water near Desk B-12 power outlet",
      "assignedStaffId": "staff_1",
      "assignedStaffName": "Bilal Ahmed",
      "slaMinutes": 30,
      "status": "Open",
      "createdAt": Timestamp.fromDate(DateTime.parse("2026-12-02T14:40:00Z")),
    },
    {
      "deskId": "A-04",
      "floor": "Floor 1",
      "category": "IT Support",
      "priority": "Medium",
      "summary": "Desk monitor HDMI cable has no signal",
      "assignedStaffId": "staff_17",
      "assignedStaffName": "Ayesha Siddiqa",
      "slaMinutes": 60,
      "status": "Open",
      "createdAt": Timestamp.fromDate(DateTime.parse("2026-12-02T15:05:00Z")),
    },
    {
      "deskId": "C-08",
      "floor": "Floor 2",
      "category": "Technician",
      "priority": "Low",
      "summary": "Ergonomic chair pneumatic height lever is loose",
      "assignedStaffId": "staff_13",
      "assignedStaffName": "Salman Butt",
      "slaMinutes": 120,
      "status": "In Progress",
      "createdAt": Timestamp.fromDate(DateTime.parse("2026-12-02T13:15:00Z")),
    },
    {
      "deskId": "P-01",
      "floor": "Floor 1",
      "category": "Plumber",
      "priority": "High",
      "summary": "Pantry sink drain slow and water pooling near floor",
      "assignedStaffId": "staff_9",
      "assignedStaffName": "Nadeem Akram",
      "slaMinutes": 45,
      "status": "Open",
      "createdAt": Timestamp.fromDate(DateTime.parse("2026-12-02T15:30:00Z")),
    },
    {
      "deskId": "M-03",
      "floor": "Floor 3",
      "category": "Office Boy",
      "priority": "Low",
      "summary": "Meeting room table wipe-down and fresh water bottles needed",
      "assignedStaffId": "staff_1",
      "assignedStaffName": "Usman Tariq",
      "slaMinutes": 20,
      "status": "Resolved",
      "createdAt": Timestamp.fromDate(DateTime.parse("2026-12-02T11:50:00Z")),
    },
  ];

  static Future<void> seedOnce() async {
    final firestore = FirebaseFirestore.instance;
    final batch = firestore.batch();

    for (final ticket in initialTickets) {
      final docRef = firestore.collection('tickets').doc();
      batch.set(docRef, ticket);
    }

    await batch.commit();
  }
}
