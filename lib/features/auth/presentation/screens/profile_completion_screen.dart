import 'package:flutter/material.dart';

import '../../../../widgets/primary_button.dart';
import '../../data/models/signup_request_model.dart';
import 'bank_screen.dart';
import 'personal_screen.dart';
import 'professional_screen.dart';

class ProfileCompletionScreen extends StatefulWidget {
  const ProfileCompletionScreen({
    super.key,
    required this.signupData,
  });

  final SignupRequestModel signupData;

  @override
  State<ProfileCompletionScreen> createState() =>
      _ProfileCompletionScreenState();
}

class _ProfileCompletionScreenState
    extends State<ProfileCompletionScreen> {
  // ==================================================
  // Step Configuration
  // ==================================================

  static const int totalSteps = 3;

  static const List<String> stepsTitle = [
    'Personal Information',
    'Professional Information',
    'Bank Details',
  ];

  int currentStep = 0;

  // ==================================================
  // Step Keys
  // ==================================================

  final GlobalKey<Step1PersonalState> _personalStepKey =
  GlobalKey<Step1PersonalState>();

  final GlobalKey<Step2ProfessionalState> _professionalStepKey =
  GlobalKey<Step2ProfessionalState>();

  final GlobalKey<Step3BankState> _bankStepKey =
  GlobalKey<Step3BankState>();

  // ==================================================
  // Navigation
  // ==================================================

  void _nextStep() {
    FocusScope.of(context).unfocus();

    // --------------------------------------------------
    // Step 1 - Personal Validation
    // --------------------------------------------------

    if (currentStep == 0) {
      final isValid =
          _personalStepKey.currentState?.validateAndSave() ?? false;

      if (!isValid) {
        return;
      }
    }

    // --------------------------------------------------
    // Step 2 - Professional Validation
    // --------------------------------------------------

    if (currentStep == 1) {
      final isValid =
          _professionalStepKey.currentState?.validateAndSave() ??
              false;

      if (!isValid) {
        return;
      }
    }

    // --------------------------------------------------
    // Step 3 - Bank Validation
    // --------------------------------------------------

    if (currentStep == 2) {
      final isValid =
          _bankStepKey.currentState?.validateAndSave() ?? false;

      if (!isValid) {
        return;
      }
    }

    // --------------------------------------------------
    // Finish
    // --------------------------------------------------

    if (currentStep == totalSteps - 1) {
      _finishProfileCompletion();
      return;
    }

    // --------------------------------------------------
    // Move To Next Step
    // --------------------------------------------------

    setState(() {
      currentStep++;
    });
  }

  void _previousStep() {
    FocusScope.of(context).unfocus();

    if (currentStep == 0) {
      Navigator.pop(context);
      return;
    }

    setState(() {
      currentStep--;
    });
  }

  void _finishProfileCompletion() {
    FocusScope.of(context).unfocus();

    Navigator.pop(context);
  }

  // ==================================================
  // Step Content
  // ==================================================

  Widget _buildStepContent() {
    switch (currentStep) {
      case 0:
        return Step1Personal(
          key: _personalStepKey,
          signupData: widget.signupData,
        );

      case 1:
        return Step2Professional(
          key: _professionalStepKey,
          signupData: widget.signupData,
        );

      case 2:
        return Step3Bank(
          key: _bankStepKey,
        );

      default:
        return const SizedBox.shrink();
    }
  }

  // ==================================================
  // Step Indicator
  // ==================================================

  Widget _buildStepIndicator() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: List.generate(
          totalSteps * 2 - 1,
              (index) {
            // ------------------------------------------------
            // Connecting Line
            // ------------------------------------------------

            if (index.isOdd) {
              return Expanded(
                child: _buildStepLine(index ~/ 2),
              );
            }

            // ------------------------------------------------
            // Step Circle
            // ------------------------------------------------

            return _buildStepCircle(index ~/ 2);
          },
        ),
      ),
    );
  }

  Widget _buildStepCircle(int step) {
    final bool isActive = currentStep == step;
    final bool isCompleted = currentStep > step;
    final bool highlighted = isActive || isCompleted;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: highlighted
            ? const Color(0xFF2572BC)
            : Colors.transparent,
        border: Border.all(
          color: highlighted
              ? const Color(0xFF2572BC)
              : Colors.grey.shade300,
          width: 2,
        ),
      ),
      child: Center(
        child: isCompleted
            ? const Icon(
          Icons.check_rounded,
          color: Colors.white,
          size: 20,
        )
            : Text(
          '${step + 1}',
          style: TextStyle(
            color: isActive
                ? Colors.white
                : Colors.grey.shade600,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }

  Widget _buildStepLine(int step) {
    final bool isCompleted = currentStep > step;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
      height: 3,
      margin: const EdgeInsets.symmetric(horizontal: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: isCompleted
            ? const Color(0xFF2572BC)
            : Colors.grey.shade300,
      ),
    );
  }

  // ==================================================
  // Step Counter
  // ==================================================

  Widget _buildStepCounter(ThemeData theme) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 200),
      child: Text(
        'Step ${currentStep + 1} of $totalSteps',
        key: ValueKey(currentStep),
        style: theme.textTheme.bodyMedium?.copyWith(
          color: theme.textTheme.bodySmall?.color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  // ==================================================
  // Fixed Bottom Footer
  // ==================================================

  Widget _buildBottomActions() {
    final theme = Theme.of(context);
    final bool isLastStep = currentStep == totalSteps - 1;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(
        20,
        14,
        20,
        20,
      ),
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.06),
            blurRadius: 18,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            // --------------------------------------------------
            // Back Button
            // --------------------------------------------------

            if (currentStep > 0) ...[
              Expanded(
                child: PrimaryButton(
                  text: 'Back',
                  variant: ButtonVariant.outlined,
                  onPressed: _previousStep,
                ),
              ),

              const SizedBox(width: 12),
            ],

            // --------------------------------------------------
            // Continue / Finish Button
            // --------------------------------------------------

            Expanded(
              child: PrimaryButton(
                text: isLastStep ? 'Finish' : 'Continue',
                trailing: Icon(
                  isLastStep
                      ? Icons.check_rounded
                      : Icons.arrow_forward_rounded,
                  color: Colors.white,
                  size: 20,
                ),
                onPressed: _nextStep,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==================================================
  // Build
  // ==================================================

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,

      // ==================================================
      // IMPORTANT
      // ==================================================
      // Keyboard must NOT resize the Scaffold.
      // This keeps the footer fixed at the bottom.
      resizeToAvoidBottomInset: false,

      // ==================================================
      // App Bar
      // ==================================================

      appBar: AppBar(
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        centerTitle: true,
        title: Text(
          stepsTitle[currentStep],
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        leading: IconButton(
          onPressed: _previousStep,
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            size: 20,
          ),
        ),
      ),

      // ==================================================
      // Body
      // ==================================================

      body: SafeArea(
        top: false,
        child: Column(
          children: [
            // ------------------------------------------------
            // Step Indicator
            // ------------------------------------------------

            const SizedBox(height: 12),

            _buildStepIndicator(),

            const SizedBox(height: 12),

            // ------------------------------------------------
            // Step Counter
            // ------------------------------------------------

            _buildStepCounter(theme),

            const SizedBox(height: 16),

            // ------------------------------------------------
            // Step Content Viewport
            // ------------------------------------------------
            //
            // IMPORTANT:
            // The step content is clipped here.
            // Therefore a scrolling Step 1/2/3 can never
            // paint over the indicator above.
            //

            Expanded(
              child: ClipRect(
                child: KeyedSubtree(
                  key: ValueKey(currentStep),
                  child: _buildStepContent(),
                ),
              ),
            ),
          ],
        ),
      ),

      // ==================================================
      // Fixed Footer
      // ==================================================

      bottomNavigationBar: _buildBottomActions(),
    );
  }
}