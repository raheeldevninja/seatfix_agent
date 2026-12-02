import 'package:cloud_firestore/cloud_firestore.dart';

class StaffSeeder {
  static final List initialStaff = [
    // Office Boy
    {
      "name": "Usman Tariq",
      "role": "Office Boy",
      "activeTickets": 1,
      "available": true,
    },
    {
      "name": "Zainab Bibi",
      "role": "Office Boy",
      "activeTickets": 0,
      "available": true,
    },
    {
      "name": "Hamza Raza",
      "role": "Office Boy",
      "activeTickets": 3,
      "available": false,
    },
    {
      "name": "Faizan Mahmood",
      "role": "Office Boy",
      "activeTickets": 2,
      "available": true,
    },

    // HVAC & Electrical
    {
      "name": "Bilal Ahmed",
      "role": "HVAC & Electrical",
      "activeTickets": 1,
      "available": true,
    },
    {
      "name": "Kamran Shahzad",
      "role": "HVAC & Electrical",
      "activeTickets": 2,
      "available": true,
    },
    {
      "name": "Tariq Mehmood",
      "role": "HVAC & Electrical",
      "activeTickets": 4,
      "available": false,
    },
    {
      "name": "Adeel Hussain",
      "role": "HVAC & Electrical",
      "activeTickets": 0,
      "available": true,
    },

    // Plumber
    {
      "name": "Nadeem Akram",
      "role": "Plumber",
      "activeTickets": 1,
      "available": true,
    },
    {
      "name": "Waqas Ali",
      "role": "Plumber",
      "activeTickets": 0,
      "available": true,
    },
    {
      "name": "Shahid Iqbal",
      "role": "Plumber",
      "activeTickets": 2,
      "available": false,
    },
    {
      "name": "Rizwan Haider",
      "role": "Plumber",
      "activeTickets": 1,
      "available": true,
    },

    // Technician
    {
      "name": "Salman Butt",
      "role": "Technician",
      "activeTickets": 1,
      "available": true,
    },
    {
      "name": "Imran Siddiqui",
      "role": "Technician",
      "activeTickets": 2,
      "available": true,
    },
    {
      "name": "Junaid Farooq",
      "role": "Technician",
      "activeTickets": 3,
      "available": false,
    },
    {
      "name": "Danish Qureshi",
      "role": "Technician",
      "activeTickets": 0,
      "available": true,
    },

    // IT Support
    {
      "name": "Ayesha Siddiqa",
      "role": "IT Support",
      "activeTickets": 1,
      "available": true,
    },
    {
      "name": "Huzaifa Khan",
      "role": "IT Support",
      "activeTickets": 2,
      "available": true,
    },
    {
      "name": "Mehwish Tariq",
      "role": "IT Support",
      "activeTickets": 3,
      "available": false,
    },
    {
      "name": "Umer Farooq",
      "role": "IT Support",
      "activeTickets": 0,
      "available": true,
    },
  ];

  static Future<void> seedOnce() async {
    final firestore = FirebaseFirestore.instance;
    final batch = firestore.batch();

    for (final member in initialStaff) {
      final docRef = firestore.collection('staff').doc();
      batch.set(docRef, member);
    }

    await batch.commit();
  }
}
