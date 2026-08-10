import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/constants/google_api_constants.dart';
import '../../../../core/utils/app_size.dart';
import '../../../../core/utils/validators.dart';
import '../../data/models/signup_address_model.dart';
import '../../data/models/signup_request_model.dart';
import '../widgets/step_one/address_information_section.dart';
import '../widgets/step_one/personal_information_section.dart';

class Step1Personal extends StatefulWidget {
  const Step1Personal({super.key, required this.signupData});

  final SignupRequestModel signupData;

  @override
  Step1PersonalState createState() => Step1PersonalState();
}

class Step1PersonalState extends State<Step1Personal> {
  // ==================================================
  // Controllers
  // ==================================================

  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  late final TextEditingController _phoneController;
  late final TextEditingController _dobController;
  late final TextEditingController _addressController;
  late final TextEditingController _pincodeController;

  // ==================================================
  // Focus Nodes
  // ==================================================

  late final FocusNode _phoneFocusNode;
  late final FocusNode _dobFocusNode;
  late final FocusNode _addressFocusNode;
  late final FocusNode _pincodeFocusNode;

  // ==================================================
  // Personal Information
  // ==================================================

  String? _gender;

  // ==================================================
  // Address Information
  // ==================================================

  String? _country;
  String? _state;
  String? _city;

  // ==================================================
  // Profile
  // ==================================================

  File? _profileFile;
  String? _profileFileName;

  // ==================================================
  // Errors
  // ==================================================

  String? _profileError;
  String? _phoneError;
  String? _genderError;
  String? _dobError;
  String? _addressError;
  String? _pincodeError;

  // ==================================================
  // Image Picker
  // ==================================================

  final ImagePicker _imagePicker = ImagePicker();

  // ==================================================
  // Init
  // ==================================================

  @override
  void initState() {
    super.initState();

    // --------------------------------------------------
    // Controllers
    // --------------------------------------------------

    _nameController = TextEditingController(
      text: widget.signupData.fullName ?? '',
    );

    _emailController = TextEditingController(
      text: widget.signupData.email ?? '',
    );

    _phoneController = TextEditingController(
      text: widget.signupData.phone ?? '',
    );

    _dobController = TextEditingController(
      text: widget.signupData.dateOfBirth ?? '',
    );

    _addressController = TextEditingController(
      text: widget.signupData.address ?? '',
    );

    _pincodeController = TextEditingController(
      text: widget.signupData.pincode ?? '',
    );

    // --------------------------------------------------
    // Focus Nodes
    // --------------------------------------------------

    _phoneFocusNode = FocusNode();
    _dobFocusNode = FocusNode();
    _addressFocusNode = FocusNode();
    _pincodeFocusNode = FocusNode();

    // --------------------------------------------------
    // Auto Scroll When Keyboard Focus Changes
    // --------------------------------------------------

    _phoneFocusNode.addListener(_handleFocusChange);
    _dobFocusNode.addListener(_handleFocusChange);
    _addressFocusNode.addListener(_handleFocusChange);
    _pincodeFocusNode.addListener(_handleFocusChange);

    // --------------------------------------------------
    // Existing Values
    // --------------------------------------------------

    _gender = widget.signupData.gender;
    _country = widget.signupData.country;
    _state = widget.signupData.state;
    _city = widget.signupData.city;
  }

  // ==================================================
  // Focus / Keyboard Handling
  // ==================================================

  void _handleFocusChange() {
    if (!mounted) {
      return;
    }

    final hasFocus =
        _phoneFocusNode.hasFocus ||
        _dobFocusNode.hasFocus ||
        _addressFocusNode.hasFocus ||
        _pincodeFocusNode.hasFocus;

    if (!hasFocus) {
      return;
    }

    // Wait until Flutter has updated the keyboard
    // and layout before scrolling.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }

      FocusNode? activeNode;

      if (_phoneFocusNode.hasFocus) {
        activeNode = _phoneFocusNode;
      } else if (_dobFocusNode.hasFocus) {
        activeNode = _dobFocusNode;
      } else if (_addressFocusNode.hasFocus) {
        activeNode = _addressFocusNode;
      } else if (_pincodeFocusNode.hasFocus) {
        activeNode = _pincodeFocusNode;
      }

      if (activeNode == null || !activeNode.hasFocus) {
        return;
      }

      final context = activeNode.context;

      if (context == null) {
        return;
      }

      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
        alignment: 0.25,
        alignmentPolicy: ScrollPositionAlignmentPolicy.explicit,
      );
    });
  }

  // ==================================================
  // Profile Photo
  // ==================================================

  Future<void> _pickProfilePhoto() async {
    FocusScope.of(context).unfocus();

    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.camera_alt_rounded),
                title: const Text('Camera'),
                onTap: () {
                  Navigator.pop(context, ImageSource.camera);
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_library_rounded),
                title: const Text('Gallery'),
                onTap: () {
                  Navigator.pop(context, ImageSource.gallery);
                },
              ),
            ],
          ),
        );
      },
    );

    if (source == null || !mounted) {
      return;
    }

    final image = await _imagePicker.pickImage(source: source);

    if (image == null || !mounted) {
      return;
    }

    setState(() {
      _profileFile = File(image.path);

      _profileFileName = 'profile_image.${image.name.split('.').last}';

      _profileError = null;
    });
  }

  // ==================================================
  // Address Selection
  // ==================================================

  void _handleAddressSelected(SignupAddressModel address) {
    final pincode = address.pincode?.trim() ?? '';

    setState(() {
      _country = address.country;
      _state = address.state;
      _city = address.city;

      _addressError = null;

      if (pincode.isEmpty) {
        _pincodeError = 'Pincode is required';
      } else if (pincode.length != 6) {
        _pincodeError = 'Enter a valid 6-digit pincode';
      } else {
        _pincodeError = null;
      }
    });

    widget.signupData
      ..address = address.fullAddress
      ..country = address.country
      ..state = address.state
      ..city = address.city
      ..pincode = address.pincode;
  }

  // ==================================================
  // Phone Live Validation
  // ==================================================

  void _handlePhoneChanged(String value) {
    if (_phoneError == null) {
      return;
    }

    final error = Validators.phone(value);

    if (error == null) {
      setState(() {
        _phoneError = null;
      });
    }
  }

  // ==================================================
  // Date of Birth Live Validation
  // ==================================================

  void _handleDateOfBirthChanged(DateTime? date) {
    if (date == null) {
      return;
    }

    final ageError = _validateAge(date);

    setState(() {
      _dobError = ageError;
    });
  }

  // ==================================================
  // Gender Live Validation
  // ==================================================

  void _handleGenderChanged(String? value) {
    setState(() {
      _gender = value;

      if (value != null && value.trim().isNotEmpty) {
        _genderError = null;
      }
    });
  }

  // ==================================================
  // Age Validation
  // ==================================================

  String? _validateAge(DateTime dateOfBirth) {
    final today = DateTime.now();

    final eighteenthBirthday = DateTime(
      today.year - 18,
      today.month,
      today.day,
    );

    if (dateOfBirth.isAfter(eighteenthBirthday)) {
      return 'You must be at least 18 years old';
    }

    return null;
  }

  // ==================================================
  // Date of Birth Validation
  // ==================================================

  String? _validateDateOfBirth() {
    final value = _dobController.text.trim();

    if (value.isEmpty) {
      return 'Date of birth is required';
    }

    try {
      final dateOfBirth = DateTime.parse(value);

      return _validateAge(dateOfBirth);
    } catch (_) {
      return 'Enter a valid date of birth';
    }
  }

  // ==================================================
  // Validation
  // ==================================================

  bool _validatePersonalInformation() {
    final profileError = _profileFile == null
        ? 'Profile photo is required'
        : null;

    final phoneError = Validators.phone(_phoneController.text);

    final dobError = _validateDateOfBirth();

    final genderError = Validators.required(_gender, field: 'Gender');

    final addressError = Validators.required(
      _addressController.text,
      field: 'Address',
    );

    final pincode = _pincodeController.text.trim();

    final pincodeError = pincode.isEmpty
        ? 'Pincode is required'
        : pincode.length != 6
        ? 'Enter a valid 6-digit pincode'
        : null;

    setState(() {
      _profileError = profileError;
      _phoneError = phoneError;
      _dobError = dobError;
      _genderError = genderError;
      _addressError = addressError;
      _pincodeError = pincodeError;
    });

    return profileError == null &&
        phoneError == null &&
        dobError == null &&
        genderError == null &&
        addressError == null &&
        pincodeError == null;
  }

  // ==================================================
  // Validate And Save
  // ==================================================

  bool validateAndSave() {
    FocusScope.of(context).unfocus();

    final isValid = _validatePersonalInformation();

    if (!isValid) {
      return false;
    }

    widget.signupData
      ..fullName = _nameController.text.trim()
      ..email = _emailController.text.trim()
      ..phone = _phoneController.text.trim()
      ..dateOfBirth = _dobController.text.trim()
      ..gender = _gender
      ..address = _addressController.text.trim()
      ..country = _country
      ..state = _state
      ..city = _city
      ..pincode = _pincodeController.text.trim();

    return true;
  }

  // ==================================================
  // Dispose
  // ==================================================

  @override
  void dispose() {
    _phoneFocusNode.removeListener(_handleFocusChange);
    _dobFocusNode.removeListener(_handleFocusChange);
    _addressFocusNode.removeListener(_handleFocusChange);
    _pincodeFocusNode.removeListener(_handleFocusChange);

    _phoneFocusNode.dispose();
    _dobFocusNode.dispose();
    _addressFocusNode.dispose();
    _pincodeFocusNode.dispose();

    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _dobController.dispose();
    _addressController.dispose();
    _pincodeController.dispose();

    super.dispose();
  }

  // ==================================================
  // Build
  // ==================================================

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);

    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: SingleChildScrollView(
        clipBehavior: Clip.hardEdge,
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        padding: EdgeInsets.fromLTRB(
          AppSize.w(20),
          AppSize.h(20),
          AppSize.w(20),
          MediaQuery.of(context).viewInsets.bottom + AppSize.h(24),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ==================================================
            // Personal Information
            // ==================================================
            PersonalInformationSection(
              nameController: _nameController,
              emailController: _emailController,
              phoneController: _phoneController,
              dateOfBirthController: _dobController,

              // Focus
              phoneFocusNode: _phoneFocusNode,
              dobFocusNode: _dobFocusNode,

              gender: _gender,

              profileFile: _profileFile,
              profileFileName: _profileFileName,
              profileError: _profileError,

              phoneError: _phoneError,
              genderError: _genderError,
              dateOfBirthError: _dobError,

              onPhoneChanged: _handlePhoneChanged,

              onGenderChanged: _handleGenderChanged,

              onProfileTap: _pickProfilePhoto,

              onDateOfBirthChanged: _handleDateOfBirthChanged,
            ),

            SizedBox(height: AppSize.h(28)),

            // ==================================================
            // Address Information
            // ==================================================
            AddressInformationSection(
              addressController: _addressController,
              pincodeController: _pincodeController,

              country: _country,
              state: _state,
              city: _city,

              googleApiKey: GoogleApiConstants.placesApiKey,

              onCountryChanged: (value) {
                setState(() {
                  _country = value;
                });
              },

              onStateChanged: (value) {
                setState(() {
                  _state = value;
                });
              },

              onCityChanged: (value) {
                setState(() {
                  _city = value;
                });
              },

              onAddressSelected: _handleAddressSelected,
            ),

            // ==================================================
            // Address Error
            // ==================================================
            if (_addressError != null) ...[
              SizedBox(height: AppSize.h(6)),

              Text(
                _addressError!,
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: Colors.red),
              ),
            ],

            // ==================================================
            // Pincode Error
            // ==================================================
            if (_pincodeError != null) ...[
              SizedBox(height: AppSize.h(6)),

              Text(
                _pincodeError!,
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: Colors.red),
              ),
            ],

            SizedBox(height: AppSize.h(20)),
          ],
        ),
      ),
    );
  }
}
