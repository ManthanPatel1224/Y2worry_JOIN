import 'package:flutter/material.dart';

import '../../../../widgets/primary_button.dart';
import 'bank_screen.dart';
import 'personal_screen.dart';
import 'professional_screen.dart';

class ProfileCompletionScreen extends StatefulWidget {
  const ProfileCompletionScreen({super.key});

  @override
  State<ProfileCompletionScreen> createState() =>
      _ProfileCompletionScreenState();
}

class _ProfileCompletionScreenState
    extends State<ProfileCompletionScreen> {
  int currentStep = 0;
  Map<String, dynamic>? userData;

  final List<String> stepsTitle = [
    "Personal Information",
    "Professional Information",
    "Bank Details",
  ];

  @override
  Widget build(BuildContext context) {
    userData ??=
    ModalRoute.of(context)?.settings.arguments
    as Map<String, dynamic>?;

    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,

        title: Text(
          stepsTitle[currentStep],
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            color: Colors.black,
          ),
        ),
      ),

      body: SafeArea(
        child: Column(
          children: [
            /// STEP INDICATOR
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 10,
              ),
              child: Row(
                children: [
                  _buildStep(0),
                  _buildLine(0),
                  _buildStep(1),
                  _buildLine(1),
                  _buildStep(2),
                ],
              ),
            ),

            const SizedBox(height: 10),

            /// STEP TITLE
            Text(
              "Step ${currentStep + 1} of 3",
              style: TextStyle(
                color: Colors.grey.shade600,
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 10),

            /// CONTENT
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    padding: EdgeInsets.only(
                      bottom:
                      MediaQuery.of(context)
                          .viewInsets
                          .bottom +
                          20,
                    ),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight,
                      ),
                      child: getStepUI(),
                    ),
                  );
                },
              ),
            ),

            /// BUTTONS
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  if (currentStep > 0)
                    Expanded(
                      child: PrimaryButton(
                        text: "Back",
                        // color: Colors.grey.shade200,
                        // textColor: Colors.black87,
                        // onTap: () {
                        //   setState(() {
                        //     currentStep--;
                        //   });
                        // },
                      ),
                    ),

                  if (currentStep > 0)
                    const SizedBox(width: 12),

                  Expanded(
                    child: PrimaryButton(
                      text: currentStep == 2
                          ? "Finish"
                          : "Next",
                      // onTap: () {
                      //   if (currentStep < 2) {
                      //     setState(() {
                      //       currentStep++;
                      //     });
                      //   } else {
                      //     Navigator.pop(context);
                      //   }
                      // },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStep(int step) {
    final bool isActive = currentStep == step;
    final bool isCompleted = currentStep > step;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),

      width: 38,
      height: 38,

      decoration: BoxDecoration(
        shape: BoxShape.circle,

        color: isCompleted
            ? Colors.green
            : isActive
            ? const Color(0xFF2572BC)
            : Colors.grey.shade300,
      ),

      child: Center(
        child: isCompleted
            ? const Icon(
          Icons.check,
          color: Colors.white,
          size: 18,
        )
            : Text(
          "${step + 1}",
          style: TextStyle(
            color: isActive
                ? Colors.white
                : Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildLine(int step) {
    return Expanded(
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),

        height: 3,

        margin:
        const EdgeInsets.symmetric(horizontal: 6),

        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),

          color: currentStep > step
              ? Colors.green
              : Colors.grey.shade300,
        ),
      ),
    );
  }

  Widget getStepUI() {
    switch (currentStep) {
      case 0:
        return Step1Personal(
          userData: userData,
        );

      case 1:
        return const Step2Professional();

      case 2:
        return const Step4Bank();

      default:
        return  Step1Personal(
          userData: userData,
        );
    }
  }
}