import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/utils/validators.dart';
import '../../data/models/category_model.dart';
import '../../data/models/signup_request_model.dart';
import '../providers/category_provider.dart';
import '../widgets/step_two/professional_information_section.dart';

class Step2Professional extends ConsumerStatefulWidget {
  const Step2Professional({super.key, required this.signupData});

  final SignupRequestModel signupData;

  @override
  ConsumerState<Step2Professional> createState() => Step2ProfessionalState();
}

class Step2ProfessionalState extends ConsumerState<Step2Professional> {
  // ==================================================
  // Controllers
  // ==================================================

  late final TextEditingController _professionalTitleController;

  late final TextEditingController _yearsOfExperienceController;

  late final TextEditingController _qualificationController;

  late final TextEditingController _registrationNumberController;

  late final TextEditingController _officeNameController;

  late final TextEditingController _consultationFeeController;

  late final TextEditingController _followUpFeeController;

  late final TextEditingController _emergencyChargesController;

  // ==================================================
  // Focus Nodes
  // ==================================================

  late final FocusNode _professionalTitleFocusNode;

  late final FocusNode _yearsOfExperienceFocusNode;

  late final FocusNode _qualificationFocusNode;

  late final FocusNode _registrationNumberFocusNode;

  late final FocusNode _officeNameFocusNode;

  late final FocusNode _consultationFeeFocusNode;

  late final FocusNode _followUpFeeFocusNode;

  late final FocusNode _emergencyFeeFocusNode;

  // ==================================================
  // Selected Values
  // ==================================================

  CategoryModel? _selectedCategory;

  String? _selectedWorkType;

  List<String> _selectedConsultationModes = [];

  // ==================================================
  // Errors
  // ==================================================

  String? _categoryError;
  String? _workTypeError;
  String? _professionalTitleError;
  String? _yearsOfExperienceError;
  String? _qualificationError;
  String? _registrationNumberError;
  String? _officeNameError;
  String? _consultationModeError;
  String? _consultationFeeError;
  String? _followUpFeeError;
  String? _emergencyChargesError;

  // ==================================================
  // Static Work Type Options
  // ==================================================

  static const List<String> _workTypes = [
    'Independent',
    'Hospital / Firm',
    'Both',
  ];

  // ==================================================
  // Lifecycle
  // ==================================================

  @override
  void initState() {
    super.initState();

    // --------------------------------------------------
    // Controllers
    // --------------------------------------------------

    _professionalTitleController = TextEditingController(
      text: widget.signupData.professionalTitle ?? '',
    );

    _yearsOfExperienceController = TextEditingController(
      text: widget.signupData.yearsOfExperience?.toString() ?? '',
    );

    _qualificationController = TextEditingController(
      text: widget.signupData.qualification ?? '',
    );

    _registrationNumberController = TextEditingController(
      text: widget.signupData.registrationNumber ?? '',
    );

    _officeNameController = TextEditingController(
      text: widget.signupData.officeName ?? '',
    );

    _consultationFeeController = TextEditingController(
      text: widget.signupData.consultationFee?.toString() ?? '',
    );

    _followUpFeeController = TextEditingController(
      text: widget.signupData.followUpFee?.toString() ?? '',
    );

    _emergencyChargesController = TextEditingController(
      text: widget.signupData.emergencyCharges?.toString() ?? '',
    );

    // --------------------------------------------------
    // Focus Nodes
    // --------------------------------------------------

    _professionalTitleFocusNode = FocusNode();

    _yearsOfExperienceFocusNode = FocusNode();

    _qualificationFocusNode = FocusNode();

    _registrationNumberFocusNode = FocusNode();

    _officeNameFocusNode = FocusNode();

    _consultationFeeFocusNode = FocusNode();

    _followUpFeeFocusNode = FocusNode();

    _emergencyFeeFocusNode = FocusNode();

    // --------------------------------------------------
    // Focus Listeners
    // --------------------------------------------------

    _professionalTitleFocusNode.addListener(_handleFocusChange);

    _yearsOfExperienceFocusNode.addListener(_handleFocusChange);

    _qualificationFocusNode.addListener(_handleFocusChange);

    _registrationNumberFocusNode.addListener(_handleFocusChange);

    _officeNameFocusNode.addListener(_handleFocusChange);

    _consultationFeeFocusNode.addListener(_handleFocusChange);

    _followUpFeeFocusNode.addListener(_handleFocusChange);

    _emergencyFeeFocusNode.addListener(_handleFocusChange);

    // --------------------------------------------------
    // Existing Values
    // --------------------------------------------------

    _selectedWorkType = widget.signupData.workType;

    _selectedConsultationModes = List<String>.from(
      widget.signupData.consultationModes ?? const [],
    );

    // --------------------------------------------------
    // Restore Category
    // --------------------------------------------------

    _restoreSelectedCategory();
  }

  // ==================================================
  // Keyboard / Auto Scroll
  // ==================================================

  void _handleFocusChange() {
    if (!mounted) {
      return;
    }

    FocusNode? focusedNode;

    if (_professionalTitleFocusNode.hasFocus) {
      focusedNode = _professionalTitleFocusNode;
    } else if (_yearsOfExperienceFocusNode.hasFocus) {
      focusedNode = _yearsOfExperienceFocusNode;
    } else if (_qualificationFocusNode.hasFocus) {
      focusedNode = _qualificationFocusNode;
    } else if (_registrationNumberFocusNode.hasFocus) {
      focusedNode = _registrationNumberFocusNode;
    } else if (_officeNameFocusNode.hasFocus) {
      focusedNode = _officeNameFocusNode;
    } else if (_consultationFeeFocusNode.hasFocus) {
      focusedNode = _consultationFeeFocusNode;
    } else if (_followUpFeeFocusNode.hasFocus) {
      focusedNode = _followUpFeeFocusNode;
    } else if (_emergencyFeeFocusNode.hasFocus) {
      focusedNode = _emergencyFeeFocusNode;
    }

    if (focusedNode == null) {
      return;
    }

    // Wait until Flutter has processed the focus change
    // and started opening the keyboard.
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted || !focusedNode!.hasFocus) {
        return;
      }

      // Give the keyboard time to update viewInsets.
      await Future<void>.delayed(const Duration(milliseconds: 150));

      if (!mounted || !focusedNode.hasFocus) {
        return;
      }

      final fieldContext = focusedNode.context;

      if (fieldContext == null) {
        return;
      }

      await Scrollable.ensureVisible(
        fieldContext,
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOut,
        alignment: 0.25,
        alignmentPolicy: ScrollPositionAlignmentPolicy.explicit,
      );
    });
  }

  // ==================================================
  // Category
  // ==================================================

  void _restoreSelectedCategory() {
    final categoryId = widget.signupData.categoryId;

    if (categoryId == null) {
      return;
    }

    final categories = ref.read(categoryProvider).valueOrNull;

    if (categories == null) {
      return;
    }

    for (final category in categories) {
      if (category.id == categoryId) {
        _selectedCategory = category;
        break;
      }
    }
  }

  List<CategoryModel> _getCategories(AsyncValue<List<CategoryModel>> state) {
    return state.when(
      data: (categories) => categories,
      loading: () => const [],
      error: (_, __) => const [],
    );
  }

  List<DropdownMenuItem<String>> _buildCategoryItems(
    List<CategoryModel> categories,
  ) {
    return categories.map((category) {
      return DropdownMenuItem<String>(
        value: category.id.toString(),
        child: Text(category.name, overflow: TextOverflow.ellipsis),
      );
    }).toList();
  }

  // ==================================================
  // Work Type
  // ==================================================

  List<DropdownMenuItem<String>> _buildWorkTypeItems() {
    return _workTypes.map((type) {
      return DropdownMenuItem<String>(value: type, child: Text(type));
    }).toList();
  }

  // ==================================================
  // Category Changed
  // ==================================================

  void _onCategoryChanged(String? value) {
    if (value == null) {
      setState(() {
        _selectedCategory = null;
        _categoryError = null;
      });

      widget.signupData.categoryId = null;

      return;
    }

    final categories = ref.read(categoryProvider).valueOrNull;

    if (categories == null) {
      return;
    }

    CategoryModel? selectedCategory;

    for (final category in categories) {
      if (category.id.toString() == value) {
        selectedCategory = category;
        break;
      }
    }

    setState(() {
      _selectedCategory = selectedCategory;
      _categoryError = null;
    });

    widget.signupData.categoryId = selectedCategory?.id;
  }

  // ==================================================
  // Work Type Changed
  // ==================================================

  void _onWorkTypeChanged(String? value) {
    setState(() {
      _selectedWorkType = value;
      _workTypeError = null;
    });

    widget.signupData.workType = value;
  }

  // ==================================================
  // Professional Title
  // ==================================================

  void _onProfessionalTitleChanged(String value) {
    if (_professionalTitleError == null) {
      return;
    }

    final error = Validators.required(
      value.trim(),
      field: 'Professional title',
    );

    if (error == null) {
      setState(() {
        _professionalTitleError = null;
      });
    }
  }

  // ==================================================
  // Years Of Experience
  // ==================================================

  void _onYearsOfExperienceChanged(String value) {
    if (_yearsOfExperienceError == null) {
      return;
    }

    final text = value.trim();

    String? error;

    if (text.isEmpty) {
      error = 'Years of experience is required';
    } else {
      final years = int.tryParse(text);

      if (years == null) {
        error = 'Enter a valid number';
      } else if (years < 0) {
        error = 'Experience cannot be negative';
      }
    }

    if (error == null) {
      setState(() {
        _yearsOfExperienceError = null;
      });
    }
  }

  // ==================================================
  // Qualification
  // ==================================================

  void _onQualificationChanged(String value) {
    if (_qualificationError == null) {
      return;
    }

    final error = Validators.required(value.trim(), field: 'Qualification');

    if (error == null) {
      setState(() {
        _qualificationError = null;
      });
    }
  }

  // ==================================================
  // Registration Number
  // ==================================================

  void _onRegistrationNumberChanged(String value) {
    if (_registrationNumberError == null) {
      return;
    }

    final error = Validators.required(
      value.trim(),
      field: 'Registration / License number',
    );

    if (error == null) {
      setState(() {
        _registrationNumberError = null;
      });
    }
  }

  // ==================================================
  // Office Name
  // ==================================================

  void _onOfficeNameChanged(String value) {
    if (_officeNameError == null) {
      return;
    }

    if (value.trim().isNotEmpty) {
      setState(() {
        _officeNameError = null;
      });
    }
  }

  // ==================================================
  // Consultation Fee
  // ==================================================

  void _onConsultationFeeChanged(String value) {
    if (_consultationFeeError == null) {
      return;
    }

    final error = _validateRequiredFee(value.trim(), 'Consultation fee');

    if (error == null) {
      setState(() {
        _consultationFeeError = null;
      });
    }
  }

  // ==================================================
  // Follow-up Fee
  // ==================================================

  void _onFollowUpFeeChanged(String value) {
    if (_followUpFeeError == null) {
      return;
    }

    final error = _validateOptionalFee(value.trim(), 'Follow-up fee');

    if (error == null) {
      setState(() {
        _followUpFeeError = null;
      });
    }
  }

  // ==================================================
  // Emergency Fee
  // ==================================================

  void _onEmergencyFeeChanged(String value) {
    if (_emergencyChargesError == null) {
      return;
    }

    final error = _validateOptionalFee(value.trim(), 'Emergency charges');

    if (error == null) {
      setState(() {
        _emergencyChargesError = null;
      });
    }
  }

  // ==================================================
  // Consultation Modes Changed
  // ==================================================

  void _onConsultationModesChanged(List<String> modes) {
    setState(() {
      _selectedConsultationModes = List<String>.from(modes);

      _consultationModeError = null;
    });

    widget.signupData.consultationModes = List<String>.from(modes);
  }

  // ==================================================
  // Validate & Save
  // ==================================================

  bool validateAndSave() {
    FocusScope.of(context).unfocus();

    final professionalTitle = _professionalTitleController.text.trim();

    final yearsText = _yearsOfExperienceController.text.trim();

    final qualification = _qualificationController.text.trim();

    final registrationNumber = _registrationNumberController.text.trim();

    final officeName = _officeNameController.text.trim();

    final consultationFee = _consultationFeeController.text.trim();

    final followUpFee = _followUpFeeController.text.trim();

    final emergencyCharges = _emergencyChargesController.text.trim();

    // --------------------------------------------------
    // Category
    // --------------------------------------------------

    final categoryError = _selectedCategory == null
        ? 'Category is required'
        : null;

    // --------------------------------------------------
    // Work Type
    // --------------------------------------------------

    final workTypeError =
        _selectedWorkType == null || _selectedWorkType!.trim().isEmpty
        ? 'Work type is required'
        : null;

    // --------------------------------------------------
    // Professional Title
    // --------------------------------------------------

    final professionalTitleError = Validators.required(
      professionalTitle,
      field: 'Professional title',
    );

    // --------------------------------------------------
    // Years Of Experience
    // --------------------------------------------------

    String? yearsOfExperienceError;

    if (yearsText.isEmpty) {
      yearsOfExperienceError = 'Years of experience is required';
    } else {
      final years = int.tryParse(yearsText);

      if (years == null) {
        yearsOfExperienceError = 'Enter a valid number';
      } else if (years < 0) {
        yearsOfExperienceError = 'Experience cannot be negative';
      }
    }

    // --------------------------------------------------
    // Qualification
    // --------------------------------------------------

    final qualificationError = Validators.required(
      qualification,
      field: 'Qualification',
    );

    // --------------------------------------------------
    // Registration Number
    // --------------------------------------------------

    final registrationNumberError = Validators.required(
      registrationNumber,
      field: 'Registration / License number',
    );

    // --------------------------------------------------
    // Office Name
    // --------------------------------------------------

    String? officeNameError;

    if (officeName.isEmpty) {
      officeNameError = 'Clinic / Office name is required';
    }

    // --------------------------------------------------
    // Consultation Mode
    // --------------------------------------------------

    final consultationModeError = _selectedConsultationModes.isEmpty
        ? 'Select at least one consultation mode'
        : null;

    // --------------------------------------------------
    // Consultation Fee
    // --------------------------------------------------

    final consultationFeeError = _validateRequiredFee(
      consultationFee,
      'Consultation fee',
    );

    // --------------------------------------------------
    // Follow-up Fee
    // --------------------------------------------------

    final followUpFeeError = _validateOptionalFee(followUpFee, 'Follow-up fee');

    // --------------------------------------------------
    // Emergency Charges
    // --------------------------------------------------

    final emergencyChargesError = _validateOptionalFee(
      emergencyCharges,
      'Emergency charges',
    );

    // --------------------------------------------------
    // Update Errors
    // --------------------------------------------------

    setState(() {
      _categoryError = categoryError;
      _workTypeError = workTypeError;
      _professionalTitleError = professionalTitleError;
      _yearsOfExperienceError = yearsOfExperienceError;
      _qualificationError = qualificationError;
      _registrationNumberError = registrationNumberError;
      _officeNameError = officeNameError;
      _consultationModeError = consultationModeError;
      _consultationFeeError = consultationFeeError;
      _followUpFeeError = followUpFeeError;
      _emergencyChargesError = emergencyChargesError;
    });

    // --------------------------------------------------
    // Final Validation
    // --------------------------------------------------

    final isValid =
        _categoryError == null &&
        _workTypeError == null &&
        _professionalTitleError == null &&
        _yearsOfExperienceError == null &&
        _qualificationError == null &&
        _registrationNumberError == null &&
        _officeNameError == null &&
        _consultationModeError == null &&
        _consultationFeeError == null &&
        _followUpFeeError == null &&
        _emergencyChargesError == null;

    if (!isValid) {
      return false;
    }

    // --------------------------------------------------
    // Parse Numeric Values
    // --------------------------------------------------

    final yearsOfExperience = int.parse(yearsText);

    final consultationAmount = double.parse(consultationFee);

    final followUpAmount = followUpFee.isEmpty
        ? null
        : double.parse(followUpFee);

    final emergencyAmount = emergencyCharges.isEmpty
        ? null
        : double.parse(emergencyCharges);

    // --------------------------------------------------
    // Save Professional Information
    // --------------------------------------------------

    widget.signupData
      ..categoryId = _selectedCategory!.id
      ..professionalTitle = professionalTitle
      ..yearsOfExperience = yearsOfExperience
      ..qualification = qualification
      ..registrationNumber = registrationNumber
      ..officeName = officeName
      ..workType = _selectedWorkType
      ..consultationModes = List<String>.from(_selectedConsultationModes)
      ..consultationFee = consultationAmount
      ..followUpFee = followUpAmount
      ..emergencyCharges = emergencyAmount;

    return true;
  }

  // ==================================================
  // Required Fee Validation
  // ==================================================

  String? _validateRequiredFee(String value, String fieldName) {
    if (value.isEmpty) {
      return '$fieldName is required';
    }

    final amount = double.tryParse(value);

    if (amount == null) {
      return 'Enter a valid $fieldName';
    }

    if (amount < 0) {
      return '$fieldName cannot be negative';
    }

    return null;
  }

  // ==================================================
  // Optional Fee Validation
  // ==================================================

  String? _validateOptionalFee(String value, String fieldName) {
    if (value.isEmpty) {
      return null;
    }

    final amount = double.tryParse(value);

    if (amount == null) {
      return 'Enter a valid $fieldName';
    }

    if (amount < 0) {
      return '$fieldName cannot be negative';
    }

    return null;
  }

  // ==================================================
  // Dispose Focus Nodes
  // ==================================================

  void _disposeFocusNode(FocusNode node) {
    node.removeListener(_handleFocusChange);
    node.dispose();
  }

  // ==================================================
  // Dispose
  // ==================================================

  @override
  void dispose() {
    // --------------------------------------------------
    // Remove Focus Listeners + Dispose
    // --------------------------------------------------

    _disposeFocusNode(_professionalTitleFocusNode);

    _disposeFocusNode(_yearsOfExperienceFocusNode);

    _disposeFocusNode(_qualificationFocusNode);

    _disposeFocusNode(_registrationNumberFocusNode);

    _disposeFocusNode(_officeNameFocusNode);

    _disposeFocusNode(_consultationFeeFocusNode);

    _disposeFocusNode(_followUpFeeFocusNode);

    _disposeFocusNode(_emergencyFeeFocusNode);

    // --------------------------------------------------
    // Controllers
    // --------------------------------------------------

    _professionalTitleController.dispose();
    _yearsOfExperienceController.dispose();
    _qualificationController.dispose();
    _registrationNumberController.dispose();
    _officeNameController.dispose();
    _consultationFeeController.dispose();
    _followUpFeeController.dispose();
    _emergencyChargesController.dispose();

    super.dispose();
  }

  // ==================================================
  // Build
  // ==================================================

  @override
  Widget build(BuildContext context) {
    final categoryState = ref.watch(categoryProvider);

    final categories = _getCategories(categoryState);

    final categoryItems = _buildCategoryItems(categories);

    final categoryValue = _selectedCategory?.id.toString();

    // --------------------------------------------------
    // Keyboard height
    // --------------------------------------------------

    final keyboardHeight = MediaQuery.viewInsetsOf(context).bottom;

    return SingleChildScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,

      // --------------------------------------------------
      // IMPORTANT:
      // Add keyboard height to the bottom of the scroll area.
      //
      // This gives Follow-up Fee and Emergency Charges
      // enough scrollable space to move above the keyboard.
      // --------------------------------------------------
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 0,
        bottom: 24 + keyboardHeight,
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // ==================================================
          // Category API State
          // ==================================================
          categoryState.when(
            loading: () => const Padding(
              padding: EdgeInsets.only(bottom: 12),
              child: LinearProgressIndicator(minHeight: 2),
            ),

            error: (error, stackTrace) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text(
                'Unable to load categories. '
                'Please try again.',
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: Colors.red),
              ),
            ),

            data: (_) => const SizedBox.shrink(),
          ),

          // ==================================================
          // Professional Form
          // ==================================================
          ProfessionalInformationSection(
            // ------------------------------------------------
            // Values
            // ------------------------------------------------
            category: categoryValue,

            workType: _selectedWorkType,

            selectedConsultationModes: _selectedConsultationModes,

            // ------------------------------------------------
            // Dropdown Items
            // ------------------------------------------------
            categoryItems: categoryItems,

            workTypeItems: _buildWorkTypeItems(),

            // ------------------------------------------------
            // Controllers
            // ------------------------------------------------
            professionalTitleController: _professionalTitleController,

            yearsOfExperienceController: _yearsOfExperienceController,

            qualificationController: _qualificationController,

            registrationNumberController: _registrationNumberController,

            officeNameController: _officeNameController,

            consultationFeeController: _consultationFeeController,

            followUpFeeController: _followUpFeeController,

            emergencyFeeController: _emergencyChargesController,

            // ------------------------------------------------
            // Focus Nodes
            // ------------------------------------------------
            professionalTitleFocusNode: _professionalTitleFocusNode,

            yearsOfExperienceFocusNode: _yearsOfExperienceFocusNode,

            qualificationFocusNode: _qualificationFocusNode,

            registrationNumberFocusNode: _registrationNumberFocusNode,

            officeNameFocusNode: _officeNameFocusNode,

            consultationFeeFocusNode: _consultationFeeFocusNode,

            followUpFeeFocusNode: _followUpFeeFocusNode,

            emergencyFeeFocusNode: _emergencyFeeFocusNode,

            // ------------------------------------------------
            // Dropdown Callbacks
            // ------------------------------------------------
            onCategoryChanged: _onCategoryChanged,

            onWorkTypeChanged: _onWorkTypeChanged,

            onConsultationModesChanged: _onConsultationModesChanged,

            // ------------------------------------------------
            // Text Callbacks
            // ------------------------------------------------
            onProfessionalTitleChanged: _onProfessionalTitleChanged,

            onYearsOfExperienceChanged: _onYearsOfExperienceChanged,

            onQualificationChanged: _onQualificationChanged,

            onRegistrationNumberChanged: _onRegistrationNumberChanged,

            onOfficeNameChanged: _onOfficeNameChanged,

            onConsultationFeeChanged: _onConsultationFeeChanged,

            onFollowUpFeeChanged: _onFollowUpFeeChanged,

            onEmergencyFeeChanged: _onEmergencyFeeChanged,

            // ------------------------------------------------
            // Errors
            // ------------------------------------------------
            categoryError: _categoryError,

            workTypeError: _workTypeError,

            professionalTitleError: _professionalTitleError,

            yearsOfExperienceError: _yearsOfExperienceError,

            qualificationError: _qualificationError,

            registrationNumberError: _registrationNumberError,

            officeNameError: _officeNameError,

            consultationModeError: _consultationModeError,

            consultationFeeError: _consultationFeeError,

            followUpFeeError: _followUpFeeError,

            emergencyFeeError: _emergencyChargesError,
          ),
        ],
      ),
    );
  }
}
