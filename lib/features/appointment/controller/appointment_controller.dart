import 'package:flutter/material.dart';

import '../data/models/appointment_model.dart';


enum AppointmentFilter {
  all,
  today,
  upcoming,
  completed,
  pending,
}

class AppointmentController extends ChangeNotifier {

  bool isLoading = false;

  AppointmentFilter selectedFilter =
      AppointmentFilter.all;

  List<AppointmentModel> appointments = [

    AppointmentModel(
      id: 1,
      patientName: "Deepak Rao",
      date: "Jan 14 2026",
      time: "11:30 AM",
      amount: "₹500",
      status: "Pending",
      type: "Consultation",
    ),

    AppointmentModel(
      id: 2,
      patientName: "Deepak Rao",
      date: "Jan 14 2026",
      time: "11:30 AM",
      amount: "₹500",
      status: "Pending",
      type: "Consultation",
    ),

    AppointmentModel(
      id: 3,
      patientName: "Priya Patel",
      date: "Today",
      time: "2:00 PM",
      amount: "₹700",
      status: "Completed",
      type: "Follow Up",
    ),
  ];

  void changeFilter(AppointmentFilter filter){

    selectedFilter = filter;

    notifyListeners();
  }

  List<AppointmentModel> get filteredAppointments{

    switch(selectedFilter){

      case AppointmentFilter.today:

        return appointments
            .where((e)=>e.date=="Today")
            .toList();

      case AppointmentFilter.completed:

        return appointments
            .where((e)=>e.status=="Completed")
            .toList();

      case AppointmentFilter.pending:

        return appointments
            .where((e)=>e.status=="Pending")
            .toList();

      default:

        return appointments;
    }
  }
}