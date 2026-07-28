import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../widgets/buildSelectField.dart';
import '../../../../widgets/custom_text_field.dart';

class Step2Professional extends StatefulWidget {
  const Step2Professional({super.key});

  @override
  State<Step2Professional> createState() => _Step2ProfessionalState();
}

class _Step2ProfessionalState extends State<Step2Professional> {
  final categoryController = TextEditingController();
  final yoeController = TextEditingController();
  final qualificationController = TextEditingController();
  final officeController = TextEditingController();

  String? selectCategory;
  String? selectWorkType;
  String? selectConsultationMode;

  final List<String> categories = ["Doctor", "Adv. Doctor", "CA"];
  final List<String> workTypes = ["Full Time", "Part Time"];
  final List<String> consultationModes = ["Online", "Offline"];

  void getCategories(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return ListView(
          padding: EdgeInsets.all(10),
          children: categories
              .map(
                (category) => Padding(
                  padding: EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    tileColor: Colors.grey.shade200,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    title: Text(category),
                    onTap: () {
                      print("Category Clicked");
                      setState(() {
                        selectCategory = category;
                      });
                      Navigator.pop(context);
                    },
                  ),
                ),
              )
              .toList(),
        );
      },
    );
  }

  void getWorkTypes(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return ListView(
          padding: EdgeInsets.all(10),
          children: workTypes
              .map(
                (work) => Padding(
                  padding: EdgeInsetsGeometry.all(10),
                  child: ListTile(
                    tileColor: Colors.grey.shade200,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    title: Text(work),
                    onTap: () {
                      print("Work Type Clicked");
                      setState(() {
                        selectWorkType = work;
                      });
                      Navigator.pop(context);
                    },
                  ),
                ),
              )
              .toList(),
        );
      },
    );
  }

  void getConsultationModes(BuildContext context) {
    showModalBottomSheet(context: context, builder: (context) {
      return ListView(
        padding: EdgeInsets.all(10),
        children: consultationModes
          .map((mode) => Padding(
            padding: EdgeInsets.only(bottom: 10),
            child: ListTile(
              tileColor: Colors.grey.shade200,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              title: Text(mode),
              onTap: () {
                print("Consultation Mode Clicked");
                setState(() {
                  selectConsultationMode = mode;
                });
                Navigator.pop(context);
              },
            )),
          )
          .toList(),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsetsGeometry.all(20),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Buildselectfield(
                  title: selectCategory ?? "Select Category *",
                  icon: Icons.arrow_drop_down_outlined,
                  size: 25,
                  onTap: () {
                    getCategories(context);
                    print("Category Clicked");
                  },
                ),
              ),
              const SizedBox(width: 5),
              Expanded(
                child: Buildselectfield(
                  title: selectWorkType ?? "Work Type",
                  icon: Icons.arrow_drop_down_outlined,
                  size: 25,
                  onTap: () {
                    getWorkTypes(context);
                    print("Work Type Clicked");
                  },
                ),
              ),
            ],
          ),
          CustomTextField(
            hintText: "Years of Experience *",
            controller: yoeController,
            hideCounter: true,
            maxLength: 1,
          ),
          CustomTextField(
            hintText: "MBBS, MD, etc.",
            labelText: "Qualification *",
            controller: qualificationController,
            hideCounter: true,
            maxLength: 1,
          ),
          CustomTextField(
            hintText: "Ex. MCI-12345",
            labelText: "Registration / License Number *",
            controller: qualificationController,
            hideCounter: true,
            maxLength: 1,
          ),
          CustomTextField(
            hintText: "Clinic / Office Name",
            controller: qualificationController,
            hideCounter: true,
            maxLength: 1,
          ),
          CustomTextField(
            hintText: "Issuing Authority [Auto-Detected]",
            controller: qualificationController,
            hideCounter: true,
            enabled: false,
            maxLength: 1,
            onTap: () {
              print("Issuing Authority Clicked");
            },
          ),
          const SizedBox(width: 10),
          Buildselectfield(
            title: selectConsultationMode ?? "Consultation Mode",
            icon: Icons.arrow_drop_down_outlined,
            size: 25,
            onTap: () {
              getConsultationModes(context);
              print("Consultation Mode Clicked");
            },
          ),
          CustomTextField(
            hintText: "Consultation Fee *",
            prefixIcon: Icons.currency_rupee_outlined,
            controller: qualificationController,
            hideCounter: true,
            maxLength: 1,
          ),
          CustomTextField(
            hintText: "Follow-up Fee *",
            prefixIcon: Icons.currency_rupee_outlined,
            controller: qualificationController,
            hideCounter: true,
            maxLength: 1,
          ),
          CustomTextField(
            hintText: "Emergency Fee *",
            prefixIcon: Icons.currency_rupee_outlined,
            controller: qualificationController,
            hideCounter: true,
            maxLength: 1,
          ),
        ],
      ),
    );
  }
}
